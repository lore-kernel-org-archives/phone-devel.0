Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016895;
	b=AC5u0l5vLNnQF/hM6CUZ6TCCwBCPFolyTufKHzgWxMS0e2xCsc5NKrX55MsX656eeapb
	 BJIu/liRE0Ij58191g1SapCAiaruP2LgiAMzTeBfisCZ6b14Rjw4S3kaCtj8YwOvQlUAi
	 DGwd8HdSgzr8vNTNaTZUFD+Uk85oLyvKkeOdz+8MZ86oEhKWa65co2HwkKuLa3ZK9rdLP
	 tSZ2ctZrNeiIZ1J39eLKXJO1t+rd6gRR+sGwsTEaR5MM4zxFgJnVIFireYSi1EMDmnyeX
	 8dYqo7t6MYzqqMGYEQWB26WlMYM/4QBwObOkKvHEUUTqR30fz4a1n782oWeFtm9t7WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DjOx0APGDAdB7xA5gX4T1n+gWcEgZPLhkGhZGA9Uo0w=;
	b=q67yH3FmmKNFOYqQU30nCEkC1lhuS2uHw+r8p7Mp/QmZIxdMiVUaCpVJW5cMpaMw7ieS
	 cuqULu9LyS+2SmnKaJZJst2kelDV+dm6+9JvllFs4R09kq8RpCm5Jmk3AAuwVMdK3rhB2
	 z3ikzIL2AdYGxv2ugHC/QhVeJjWe/ifSRunFtSe2yrtzrzruSUwklhIZpM3GUhi3vrvmJ
	 skGFIZtfmhCRNxo+hGa7UVzI4k2Qtseyg2eIiszexAH5lqGAztq/fKxXto9slpmY+8Zun
	 I35+hROLs2iTGgWODs84GRST9l21PTHxlZrze6Kpkcc91xAYN4+xNOhra4A6CxRZnRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7MR+zbc;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA31606A31A
	for <phone-devel@vger.kernel.org>; Wed, 23 Dec 2026 09:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7MR+zbc
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso909568f8f.3
        for <phone-devel@vger.kernel.org>; Wed, 23 Dec 2026 01:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798016893; x=1798621693; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DjOx0APGDAdB7xA5gX4T1n+gWcEgZPLhkGhZGA9Uo0w=;
        b=j7MR+zbcpOCxDj/vmnH8h8xspFRTIIchvwp8oBH+yIrPDZbYI1RYJHvNMn8lE/VPW2
         UkHJXiRYjqWc1Hgtx8q5IuzmULZHKEMnSQoP1QAxcAZ9Nm84iYfA+nkNgZDn5TDyfCgc
         lKURho9fgyIitBeCrnKE3VtJN0j3V6UDE8mcxoXVMAxqE21pHUOemPbZ19tEauW7iZ7C
         fhdlWLWqntyJwKjKv/morEO4kB6gtQF23NoUXkpBEDDqGoxX7As5UoCzFIjbyuO/lSyi
         n0Wj7yiZ4BquQGeIYf4hUtZXOMknMgBy4zHms/XDUBLdfypO1fitzI5fmrKcJ5/rOeKh
         n1Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016893; x=1798621693;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DjOx0APGDAdB7xA5gX4T1n+gWcEgZPLhkGhZGA9Uo0w=;
        b=uKUl9tphTpx7SL6NVquntU7NDpO6mko0vMEWNub9p2qAT5SBRjpA7Z6WKqBBqD8SJW
         v6yrkZm63nBNUlgt853gpRimbebkI7gmKUcnPIymZJx32ZM+VYbBG8Mes1pBDk7yLtZx
         LD8nm+QCQhTO0B2LqRV9sFKrIm0fxPOQXRHQGUNBRx37nnorL9QHqqo3yDjBIx1i2lcm
         Hlsc8BPcz4pM5Si2vYg+u6Jj9m4hxODjrn2wRadzF/bp+04huhqyowl/lZznLMtT/SNR
         FzbC49Q7/9e2UBtThdu/zm2RWNiNy9UJ1s5fEhvUvlJYTafiula1hB0Ir32yVWZ3uals
         WLdA==
X-Forwarded-Encrypted: i=1; AL+hErFqscDs+4JSRdlRsjpZ+elrD2IAnMwfmacAdlAuszF5o92Hl2WHLCPQjTHujJWfYK2F+bmyMgj0+g0PcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9EaFg2MLvwzzKCNB8yNw+DY+4uEzI+QbsHrZs5I0f8AjKiWEb
	bOu6gPtQ+g0GYxdqTzYYDXCxkrJoliOoVmxPNX3EPDvozhE8ys5WMrNe
X-Gm-Gg: AZFdTZczuglHgwjjFBTMTnVlicGcr5qVW64t9S9EmGJ/oOO1YYNxk4uDDM2ks1Nb+VT
	g+XUqwJlzdfk95RbxKmZBGUi3jZxyWml5ff80bf5biFDFoqUu2vVvRtVtqqQ2B0IsVXasvfzPiw
	L/hjjXGm2P7dtlVyITeDmmq84YBIky+KiiFE3uQn1Ji/aDF6XrXiSIHfYUKmP5g6lbyDMePqGgb
	2fwf3Cie4om4KPPulWZ5sak3lmv+5yNYkiNdAv00s6IJg6DlXhIwTAyH7tTQoCAQ4YR4ZhPdwS6
	whGv0W8OpMREG+enOqwCoSGPGbrXvMy36zPGJT6OS/HHGLRQLldps8onN2UbugXBSzI3NgtoNgf
	HroKwG/n69fXKNt7mSJ2B2UxIKdtn2jDU+H3ImBVfzZKGNb2Fq6MUV/gYlHcaR+mlPST7DANOm2
	ZQF0tTrSrQC+jDcEyjod/koheKozQ/QF+Kbtnb0KzvFb3jFqB3VycU/Tf1rgSdPpyckSmwtS5b+
	7YH3dqE0CU76D3QBYd1N1ju6G8EKaCz68PkdpplEeLhXsgf+/oBVtRGMdWvy4UpUU9SbmAiFj78
	NUx3aAT6aZMhWkSZUH3x+oFAiYOsl64LES/MvzXeNfUR0h3QkAMxowJ08LmNHyUHQU7J3w==
X-Received: by 2002:a05:600c:c096:b0:4bd:c6db:18ab with SMTP id 5b1f17b1804b1-4bdcf8c0893mr74868705e9.14.1798016893281;
        Wed, 23 Dec 2026 01:08:13 -0800 (PST)
Received: from legfed1 ([2a00:79c0:ad3:c00:22ea:3d6a:5919:85f8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm30338484f8f.59.2026.12.23.01.08.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:08:12 -0800 (PST)
Date: Wed, 23 Dec 2026 10:08:11 +0100
From: Dimitri Fedrau <dima.fedrau@gmail.com>
To: david@ixit.cz
Cc: Sebastian Reichel <sre@kernel.org>,
	Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
	Thomas Antoine <t.antoine@uclouvain.be>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-pm@vger.kernel.org, stable@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 4/5] power: supply: max1720x: fix current overflow and
 capacity truncation
Message-ID: <20261223090811.GC101903@legfed1>
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
 <20261208-max1720x-fixes-v1-4-8fd6760bc8dd@ixit.cz>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-max1720x-fixes-v1-4-8fd6760bc8dd@ixit.cz>

Am Tue, Dec 08, 2026 at 05:35:49PM +0100 schrieb David Heidelberg via B4 Relay:
> From: David Heidelberg <david@ixit.cz>
> 
> max172xx_current_to_voltage() multiplies a signed 16-bit register value
> by 156252 in 32-bit int arithmetic, which overflows INT_MAX whenever
> |reg| > 13743 (+/-21.5 mV across RSense, i.e., +/-2.15 A at the default
> 10 mOhm sense resistor). The datasheet current LSB is also 1.5625 uV /
> RSense (51.2 mV / 32768 -> 156250), not 156252.
> 
> Similarly, max172xx_capacity_to_ps() divides 500000 by info->rsense
> before multiplying by the register value, truncating intermediate
> results when info->rsense does not evenly divide 500000.
> 
> Use 64-bit arithmetic via div_s64() and div_u64() so both conversions
> are overflow-free across the full 16-bit range and retain full
> precision.
> 
> Fixes: 479b6d04964b ("power: supply: add support for MAX1720x standalone fuel gauge")
> Fixes: 58ae036172b5 ("power: supply: max1720x correct capacity computation")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  drivers/power/supply/max1720x_battery.c | 28 +++++++++++++++-------------
>  1 file changed, 15 insertions(+), 13 deletions(-)
> 
> diff --git a/drivers/power/supply/max1720x_battery.c b/drivers/power/supply/max1720x_battery.c
> index 8109c73c0433a..0e4bb44de1039 100644
> --- a/drivers/power/supply/max1720x_battery.c
> +++ b/drivers/power/supply/max1720x_battery.c
> @@ -5,16 +5,17 @@
>   * based on max1721x_battery.c
>   *
>   * Copyright (C) 2024 Liebherr-Electronics and Drives GmbH
>   */
>  
>  #include <linux/bitfield.h>
>  #include <linux/i2c.h>
>  #include <linux/limits.h>
> +#include <linux/math64.h>
>  #include <linux/module.h>
>  #include <linux/nvmem-provider.h>
>  #include <linux/power_supply.h>
>  #include <linux/regmap.h>
>  
>  #include <linux/unaligned.h>
>  
>  /* SBS compliant registers */
> @@ -287,44 +288,41 @@ static int max172xx_percent_to_ps(unsigned int reg)
>  static int max172xx_voltage_to_ps(unsigned int reg)
>  {
>  	return reg * 1250;	/* in uV */
>  }
>  
>  static int max172xx_capacity_to_ps(unsigned int reg,
>  				   struct max1720x_device_info *info)
>  {
> -	return reg * (500000 / info->rsense);	/* in uAh */
> +	/* LSB: 5.0 uVh / RSense; RSense LSB is 10 uOhm */
> +	return div_u64((u64)reg * 500000, info->rsense); /* in uAh */
>  }
>  
>  /*
>   * Current and temperature is signed values, so unsigned regs
>   * value must be converted to signed type
>   */
>  
>  static int max172xx_temperature_to_ps(unsigned int reg)
>  {
>  	int val = (int16_t)reg;
>  
>  	return val * 10 / 256; /* in tenths of deg. C */
>  }
>  
>  /*
> - * Calculating current registers resolution:
> - *
> - * RSense stored in 10^-5 Ohm, so measurement voltage must be
> - * in 10^-11 Volts for get current in uA.
> - * 16 bit current reg fullscale +/-51.2mV is 102400 uV.
> - * So: 102400 / 65535 * 10^5 = 156252
> + * Current register LSB is 1.5625 uV / RSense (51.2 mV / 32768).
> + * RSense is stored in 10^-5 Ohm (10 uOhm), so multiplying by 156250 and
> + * dividing by RSense yields microamps.
>   */
> -static int max172xx_current_to_voltage(unsigned int reg)
> +static int max172xx_current_to_ps(unsigned int reg,
> +				  struct max1720x_device_info *info)
>  {
> -	int val = (int16_t)reg;
> -
> -	return val * 156252;
> +	return div_s64((s64)(s16)reg * 156250, info->rsense);	/* in uA */
>  }
>  
>  static int max172xx_battery_health(struct max1720x_device_info *info,
>  				   unsigned int *health)
>  {
>  	unsigned int status, clear_mask;
>  	int ret;
>  
> @@ -418,21 +416,25 @@ static int max1720x_battery_get_property(struct power_supply *psy,
>  		val->intval = max172xx_time_to_ps(reg_val);
>  		break;
>  	case POWER_SUPPLY_PROP_TEMP:
>  		ret = regmap_read(info->regmap, MAX172XX_TEMP, &reg_val);
>  		val->intval = max172xx_temperature_to_ps(reg_val);
>  		break;
>  	case POWER_SUPPLY_PROP_CURRENT_NOW:
>  		ret = regmap_read(info->regmap, MAX172XX_CURRENT, &reg_val);
> -		val->intval = max172xx_current_to_voltage(reg_val) / info->rsense;
> +		if (ret < 0)
> +			return ret;
> +		val->intval = max172xx_current_to_ps(reg_val, info);
>  		break;
>  	case POWER_SUPPLY_PROP_CURRENT_AVG:
>  		ret = regmap_read(info->regmap, MAX172XX_AVG_CURRENT, &reg_val);
> -		val->intval = max172xx_current_to_voltage(reg_val) / info->rsense;
> +		if (ret < 0)
> +			return ret;
> +		val->intval = max172xx_current_to_ps(reg_val, info);
>  		break;
>  	case POWER_SUPPLY_PROP_CHARGE_FULL:
>  		ret = regmap_read(info->regmap, MAX172XX_FULL_CAP, &reg_val);
>  		val->intval = max172xx_capacity_to_ps(reg_val, info);
>  		break;
>  	case POWER_SUPPLY_PROP_MODEL_NAME:
>  		ret = regmap_read(info->regmap, MAX172XX_DEV_NAME, &reg_val);
>  		if (ret)
> 
> -- 
> 2.55.0
> 
>

Reviewed-by: Dimitri Fedrau <dimitri.fedrau@liebherr.com>

Best regards,
Dimitri Fedrau
