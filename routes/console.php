<?php

use Illuminate\Support\Facades\Schedule;

Schedule::command('booking:batalkan-kedaluwarsa')->everyMinute();
