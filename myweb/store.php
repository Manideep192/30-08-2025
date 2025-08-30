<?php
// Include the cleaned StoreHours class (make sure the filename/path matches)
require_once __DIR__ . '/store.php';

// Example hours and exceptions
$hours = array(
  'mon' => array('9:00-17:00'),
  'tue' => array('9:00-17:00'),
  'wed' => array('9:00-17:00'),
  'thu' => array('9:00-17:00'),
  'fri' => array('9:00-19:00'),
  'sat' => array('10:00-14:00'),
  'sun' => array() // closed
);

$exceptions = array(
  // 'Y-m-d' => array('start-end', 'start-end')
  date('Y') . '-12-25' => array(), // closed all day for Christmas
);

// Optional: customize templates (format, labels, etc.)
$options = array(
  'format'             => 'g:ia',
  'separator'          => ' – ',
  'join'               => ' and ',
  'overview_format'    => 'g:ia',
  'overview_separator' => '–',
  'overview_join'      => ', ',
  'overview_weekdays'  => array('Mon','Tue','Wed','Thu','Fri','Sat','Sun'),
  'open'               => '<div class="status-badge open">Open now</div><p>Today: {%hours%}</p>',
  'closed'             => '<div class="status-badge closed">Closed</div><p>Today: {%hours%}</p>',
  'closed_all_day'     => '<div class="status-badge closed">Closed</div><p>No hours today</p>',
);

$storeHours = new StoreHours($hours, $exceptions, $options);
$weekly = $storeHours->hours_this_week(true); // true = group same-hour days
?>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Store Hours</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link rel="stylesheet" href="store.css">
</head>
<body>
  <main class="container">
    <section class="store-hours-card" aria-labelledby="store-hours-title">
      <h1 id="store-hours-title">Store Hours</h1>

      <!-- Status & today's hours (rendered by the class) -->
      <div class="status-wrap">
        <?php $storeHours->render(); ?>
      </div>

      <!-- Today at a glance (string version) -->
      <div class="today">
        <h2>Today's Hours</h2>
        <p class="today-hours">
          <?php
            $todayStr = $storeHours->hours_today();
            echo $todayStr !== '' ? $todayStr : 'Closed';
          ?>
        </p>
      </div>

      <!-- Weekly overview -->
      <div class="week">
        <h2>This Week</h2>
        <table class="hours-table">
          <thead>
            <tr>
              <th scope="col">Day(s)</th>
              <th scope="col">Hours</th>
            </tr>
          </thead>
          <tbody>
            <?php foreach ($weekly as $days => $hrs): ?>
              <tr>
                <th scope="row"><?= htmlspecialchars($days) ?></th>
                <td><?= $hrs !== '-' ? htmlspecialchars($hrs) : '<span class="closed-text">Closed</span>' ?></td>
              </tr>
            <?php endforeach; ?>
          </tbody>
        </table>
      </div>

      <!-- Optional: inline legend -->
      <p class="legend"><span class="dot open-dot"></span> Open &nbsp;&nbsp; <span class="dot closed-dot"></span> Closed</p>
    </section>
      </main>
  </body>
</html>













<?php
/**
 * ----------------------------------
 * PHP STORE HOURS (Cleaned Version)
 * ----------------------------------
 * Based on Cory Etzkorn's php-store-hours
 * https://github.com/coryetzkorn/php-store-hours
 */

class StoreHours
{
    private $hours;
    private $exceptions;
    private $config;
    private $templates;
    private $yesterdayFlag;

    public function __construct($hours = array(), $exceptions = array(), $options = array())
    {
        $this->exceptions    = $exceptions;
        $this->yesterdayFlag = false;

        $weekdayToIndex = array(
            'mon' => 1,
            'tue' => 2,
            'wed' => 3,
            'thu' => 4,
            'fri' => 5,
            'sat' => 6,
            'sun' => 7
        );

        $this->hours = array();
        foreach ($hours as $key => $value) {
            $this->hours[$weekdayToIndex[$key]] = array_filter($value, fn($e) => trim($e) !== '');
        }

        foreach ($this->exceptions as $key => $value) {
            $this->exceptions[$key] = array_filter($value, fn($e) => trim($e) !== '');
        }

        $defaultTemplates = array(
            'open'           => '<h3>Yes, we\'re open! Today\'s hours are {%hours%}.</h3>',
            'closed'         => '<h3>Sorry, we\'re closed. Today\'s hours are {%hours%}.</h3>',
            'closed_all_day' => '<h3>Sorry, we\'re closed.</h3>',
            'separator'      => ' - ',
            'join'           => ' and ',
            'format'         => 'g:ia',
            'hours'          => '{%open%}{%separator%}{%closed%}',

            'overview_separator' => '-',
            'overview_join'      => ', ',
            'overview_format'    => 'g:ia',
            'overview_weekdays'  => array('Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun')
        );

        $this->templates = array_merge($defaultTemplates, $options);
        $this->config    = $this->templates;
    }

    private function hours_today_array($timestamp = null)
    {
        $timestamp     = (null !== $timestamp) ? $timestamp : time();
        $today         = strtotime(date('Y-m-d', $timestamp) . ' midnight');
        $weekday_short = date('N', $timestamp);

        $hours_today = $this->hours[$weekday_short] ?? array();

        foreach ($this->exceptions as $ex_day => $ex_hours) {
            if (strtotime($ex_day) === $today) {
                $hours_today = $ex_hours;
            }
        }

        return $hours_today;
    }

    public function hours_today($timestamp = null)
    {
        return $this->format_hours($this->hours_today_array($timestamp));
    }

    private function format_hours(array $ranges)
    {
        $parts = array();
        foreach ($ranges as $range) {
            $day   = '2016-01-01';
            $range = explode('-', $range);
            $start = strtotime($day . ' ' . $range[0]);
            $end   = strtotime($day . ' ' . $range[1]);
            $parts[] = date($this->config['format'], $start) . $this->config['separator'] . date($this->config['format'], $end);
        }
        return implode($this->config['join'], $parts);
    }

    private function is_open_at($timestamp = null)
    {
        $timestamp = (null !== $timestamp) ? $timestamp : time();
        $is_open   = false;
        $this->yesterdayFlag = false;

        // Check yesterday’s ranges
        $ts_yesterday    = strtotime(date('Y-m-d H:i:s', $timestamp) . ' -1 day');
        $yesterday       = date('Y-m-d', $ts_yesterday);
        $hours_yesterday = $this->hours_today_array($ts_yesterday);

        foreach ($hours_yesterday as $range) {
            $range = explode('-', $range);
            $start = strtotime($yesterday . ' ' . $range[0]);
            $end   = strtotime($yesterday . ' ' . $range[1]);
            if ($end <= $start) {
                $end = strtotime($yesterday . ' ' . $range[1] . ' +1 day');
            }
            if ($start <= $timestamp && $timestamp <= $end) {
                $is_open             = true;
                $this->yesterdayFlag = true;
                break;
            }
        }

        // Check today’s ranges
        if (!$is_open) {
            $day         = date('Y-m-d', $timestamp);
            $hours_today = $this->hours_today_array($timestamp);

            foreach ($hours_today as $range) {
                $range = explode('-', $range);
                $start = strtotime($day . ' ' . $range[0]);
                $end   = strtotime($day . ' ' . $range[1]);
                if ($end <= $start) {
                    $end = strtotime($day . ' ' . $range[1] . ' +1 day');
                }
                if ($start <= $timestamp && $timestamp <= $end) {
                    $is_open = true;
                    break;
                }
            }
        }

        return $is_open;
    }

    public function is_open($timestamp = null)
    {
        return $this->is_open_at($timestamp);
    }

    public function render($timestamp = null)
    {
        $timestamp = (null !== $timestamp) ? $timestamp : time();

        if ($this->is_open($timestamp)) {
            if ($this->yesterdayFlag) {
                $timestamp = strtotime(date('Y-m-d H:i:s', $timestamp) . ' -1 day');
            }
            $this->render_html('open', $timestamp);
        } else {
            $this->render_html('closed', $timestamp);
        }
    }

    private function render_html($template_name, $timestamp)
    {
        $template    = $this->templates;
        $hours_today = $this->hours_today_array($timestamp);
        $day         = date('Y-m-d', $timestamp);
        $output      = '';

        if (count($hours_today) > 0) {
            $hours_template = '';
            $first = true;

            foreach ($hours_today as $range) {
                $range = explode('-', $range);
                $start = strtotime($day . ' ' . $range[0]);
                $end   = strtotime($day . ' ' . $range[1]);

                if (!$first) {
                    $hours_template .= $template['join'];
                }

                $hours_template .= $template['hours'];
                $hours_template = str_replace('{%open%}', date($template['format'], $start), $hours_template);
                $hours_template = str_replace('{%closed%}', date($template['format'], $end), $hours_template);
                $hours_template = str_replace('{%separator%}', $template['separator'], $hours_template);

                $first = false;
            }

            $output .= str_replace('{%hours%}', $hours_template, $template[$template_name]);
        } else {
            $output .= $template['closed_all_day'];
        }

        echo $output;
    }

    public function hours_this_week($groupSameDays = false)
    {
        return $groupSameDays ? $this->hours_this_week_grouped() : $this->hours_this_week_simple();
    }

    private function hours_this_week_simple()
    {
        $lookup = array_combine(range(1, 7), $this->config['overview_weekdays']);
        $ret = array();
        for ($i = 1; $i <= 7; $i++) {
            $hours_str = (isset($this->hours[$i]) && count($this->hours[$i]) > 0)
                ? $this->format_hours($this->hours[$i])
                : '-';
            $ret[$lookup[$i]] = $hours_str;
        }
        return $ret;
    }

    private function hours_this_week_grouped()
    {
        $lookup = array_combine(range(1, 7), $this->config['overview_weekdays']);
        $blocks = array();

        $hours = array_filter($this->hours, fn($e) => count($e) > 0);

        foreach ($hours as $weekday => $hours2) {
            foreach ($blocks as &$block) {
                if ($block['hours'] === $hours2) {
                    $block['days'][] = $weekday;
                    continue 2;
                }
            }
            unset($block);
            $blocks[] = array('days' => array($weekday), 'hours' => $hours2);
        }

        $ret = array();
        foreach ($blocks as $block) {
            $keyparts     = array();
            $keys         = $block['days'];
            $buffer       = array();
            $lastIndex    = null;
            $minGroupSize = 3;

            foreach ($keys as $index) {
                if ($lastIndex !== null && $index - 1 !== $lastIndex) {
                    if (count($buffer) >= $minGroupSize) {
                        $keyparts[] = $lookup[$buffer[0]] . '-' . $lookup[end($buffer)];
                    } else {
                        foreach ($buffer as $b) {
                            $keyparts[] = $lookup[$b];
                        }
                    }
                    $buffer = array();
                }
                $buffer[] = $index;
                $lastIndex = $index;
            }

            if (count($buffer) >= $minGroupSize) {
                $keyparts[] = $lookup[$buffer[0]] . '-' . $lookup[end($buffer)];
            } else {
                foreach ($buffer as $b) {
                    $keyparts[] = $lookup[$b];
                }
            }

            $ret[implode(', ', $keyparts)] = $this->format_hours($block['hours']);
        }

        return $ret;
    }
}
