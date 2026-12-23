Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016974;
	b=EDl711MztxguE8Nu120Nrg3MAg+EkqhlD8Hhmp69wYt0wkjy8DqYyh9eJ9XRqvWpemRV
	 NzqVFryJIwi0BaXSLvOQZLdHEZnzRZVYTOAmWT5QnkQ11zhRkiNnDkaAfaxNOVY3QFaly
	 ElEhlE9C3pLoiCQBCozFY0Q0/w6xDADWE6aHrNeEq7EU2AUVsU9NEDMHUVAW6MB2x0nr4
	 +O3dA2IOISfEqPNIihQHVGw29gBD4S8TolZbhC5H8niVlX9HvpnpF2CepjJxI3Hp7Ejwa
	 A17ZaOimel24TxcSX1V+hK/qFuuruBY6LAkilRVBvik9f0wWRoBRcddqcUCmd5lq51w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=dFSXB8OTUPYlYK+LA1uwA4XPJB4xHzm2JUNV8eeI1sg=;
	b=uMkTRetCH98ZNZ7Z2SOYkUhEidWAsy12erbAf0jT99wEk/I+d4XkrFbl9Znsyqnk1qHg
	 iSF4w6XH1hk7EF05kIqJaVy7zHkBgndJMoYR1sRFRiAmFsr2H3xzfJYXdxsJQvSRR1Cjy
	 XTjJgy+wTpOh+iRwZeUm3LaYuf/++A0DkK+1waA+yNUsDbVZE3YwZDtavyoHgoEzW6IzN
	 6XbwuWk6lVnPsSkCZPOM6+UWWqrlAe1TCSvS31J7w6R2qXXZilYd9f52C6tAyf+41bkMG
	 KvER5Oxo9yc5B7NJuim1YektiPQWTfyaRziCLjxv+S4QD5neetYm9mfpGTqyO+VtGVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXvQ1wRq;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75940606A333
	for <phone-devel@vger.kernel.org>; Wed, 23 Dec 2026 09:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75940606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXvQ1wRq
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso1150356f8f.1
        for <phone-devel@vger.kernel.org>; Wed, 23 Dec 2026 01:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798016972; x=1798621772; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dFSXB8OTUPYlYK+LA1uwA4XPJB4xHzm2JUNV8eeI1sg=;
        b=kXvQ1wRqjpiSKVCXxIzvn8kubBp9+1n5OHBNbNFUVE8985PS5GAF5lQFASFHwxFbb7
         TS/9sgZ9ZG9QqSnQUlwOaNWRd7Vaxo8ht2502X4PwXzAXpudhrIsfZ1WF/6f7AYybZ/3
         5W1NUEeA5jObnmDwEHDFGnkeX33Q3LAXlXVp4S7Flkc9rLAQmvEiod0zPe7n7GamInjd
         ibkzRmIgh9/EuORo8Pdvmy+ID0jUyCtu7D3ntM8U/DuMFOq1i0BFsWU1+90kWlylHpDZ
         X4wCajJI3+vGqsKAwkV9ei1rEbAtR0Y/PvuWDvbOhcSVgNWRqdkLiznuGVC7WbxK913X
         V4Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016972; x=1798621772;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dFSXB8OTUPYlYK+LA1uwA4XPJB4xHzm2JUNV8eeI1sg=;
        b=ElixjV+nyMG9EN4Cv3mOnN7D1J88z6jpeH1VSooak8EFZ+IN7PqDKObTMjb00k6Pg6
         uZ5B54bkWZzmoQWhov66tqJ+MFnbewxilKSQ6mfYJadeDlU2pm37/wEN61C5M8IcnDzT
         OF6H3EYY6PaWwx0xb0OBGzxxcopRQJFy5LK+M6FEkZTyAg3/8eyyTrlS2oFymZmocYXP
         QmoZhikDWmUXk3Gp8gamrOS8OeTxKqBD598xWX+1aUAM20F3oJZf1Q+e9Tv2s02cEE1z
         jyn7c5vDI+ILyzYAAEO0s0PkW/K3s18iU4VzJ5RcVR+TUaiw0g0mQ6T8QWapuIWkK1ZL
         OWSw==
X-Forwarded-Encrypted: i=1; AL+hErGTvUSwuHqoMQbqMZoe4pz2C362L1xF8PhO8qQupbBg6kdRPZbsMjwa0p2Gaq1mevpSmAUiW6jvksdgpQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHsBXoI3qIkksWOXLhFwaZOMjZ7g/77uutv8EewxL3EhzwU2OLz
	Tji/ufdsiiMgn5/rltd+ZdKOGjFS9wwNg8qxchX6a/Mm8UdzuDff4MGv
X-Gm-Gg: AZFdTZeuH/AvqGHgPFz9zNp9COV2CpSAoFYG7TP3v9JmHsMt5VIoZjVoEZ4pMg6/rqL
	aeb6L4nbNrL5u+G/B9ZoxgPY6jA0xOl8Biy4RLXKC3gwl6t68lsMBo8dBDBLIQGo6xAArc4bw3F
	R3sEx2J9PZ5pnGN464IJFs1RVSbE6iDnDva2DvDzfKnuXssUSOQYCrCQh/HlRNqJK/K8hLLw+is
	8unHflBgYIPgrWWJF5hPfAiv16yK79Y2PqAyvFoq22RgPb8FIaikplirTlifeMzfV7ppxkzF+z8
	s6p+px1DTD0rQhiFuNycdRifjKgsU8X6mDnCrdvUK//5srbkRnRSzq6n809OJO1HyPxYu/1VH+z
	Fxu0zQNTYl152y23UlPaPw0bJU6dghgFigs4WkaO8IRog40FAnpOsBqGRPY6CoFtdDCr0l6mUis
	sMcOAbYY+uKcHHB6hHH/akvuyM5qq9f1/RRUcknNNZatt2hJ/mDep/mRzVApe0JwU7rKfOOAm6L
	iWiTd5tuQiZWnPnI7mIrcozcPZhHNo/cJ9ZqidW8ayuPZGZ8jxZopLq9aIkeAHsi4gP9LvRWEAL
	g8Nv0+vy/7f+6yTLKHgfGjx+lZTDtNjYCM2vC3flYvj26oc=
X-Received: by 2002:a5d:5345:0:b0:4ef:8e1d:4cda with SMTP id ffacd0b85a97d-4f00e1e65efmr6175753f8f.51.1798016971805;
        Wed, 23 Dec 2026 01:09:31 -0800 (PST)
Received: from legfed1 ([2a00:79c0:ad3:c00:22ea:3d6a:5919:85f8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm30146924f8f.40.2026.12.23.01.09.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:09:31 -0800 (PST)
Date: Wed, 23 Dec 2026 10:09:29 +0100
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
Subject: Re: [PATCH 1/5] power: supply: core: report simple-battery
 temperatures in 0.1 deg C
Message-ID: <20261223090929.GE101903@legfed1>
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
 <20261208-max1720x-fixes-v1-1-8fd6760bc8dd@ixit.cz>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261208-max1720x-fixes-v1-1-8fd6760bc8dd@ixit.cz>

Am Tue, Dec 08, 2026 at 05:35:46PM +0100 schrieb David Heidelberg via B4 Relay:
> From: David Heidelberg <david@ixit.cz>
> 
> struct power_supply_battery_info stores the temperature limits parsed
> from simple-battery ("alert-celsius", "ambient-celsius" and
> "operating-range-celsius") in degrees Celsius.
> The power supply class ABI, however, defines all POWER_SUPPLY_PROP_TEMP*
> properties in tenths of a degree Celsius.
> 
> The core serves these properties directly from the battery info when a
> driver does not implement them itself (e.g. max1720x for TEMP_MAX or
> TEMP_ALERT_MAX). The values are passed through unconverted, so with:
> 
>   operating-range-celsius = <0 55>;
> 
> userspace reads temp_max = 55, i.e. 5.5 °C, instead of 550.
> 
> Convert from 1 °C to 0.1 °C in power_supply_battery_info_get_prop() for
> all six temperature properties. struct power_supply_battery_info keeps
> using degrees Celsius, so drivers consuming the fields directly are
> unaffected.
> 
> Fixes: 27a2195efa8d ("power: supply: core: auto-exposure of simple-battery data")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  drivers/power/supply/power_supply_core.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
> index 4e8657f06bd03..5f454ec6fbba3 100644
> --- a/drivers/power/supply/power_supply_core.c
> +++ b/drivers/power/supply/power_supply_core.c
> @@ -1103,32 +1103,32 @@ int power_supply_battery_info_get_prop(struct power_supply_battery_info *info,
>  		return 0;
>  	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_CURRENT_MAX:
>  		val->intval = info->constant_charge_current_max_ua;
>  		return 0;
>  	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX:
>  		val->intval = info->constant_charge_voltage_max_uv;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_AMBIENT_ALERT_MIN:
> -		val->intval = info->temp_ambient_alert_min;
> +		val->intval = info->temp_ambient_alert_min * 10;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_AMBIENT_ALERT_MAX:
> -		val->intval = info->temp_ambient_alert_max;
> +		val->intval = info->temp_ambient_alert_max * 10;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_ALERT_MIN:
> -		val->intval = info->temp_alert_min;
> +		val->intval = info->temp_alert_min * 10;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_ALERT_MAX:
> -		val->intval = info->temp_alert_max;
> +		val->intval = info->temp_alert_max * 10;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_MIN:
> -		val->intval = info->temp_min;
> +		val->intval = info->temp_min * 10;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_MAX:
> -		val->intval = info->temp_max;
> +		val->intval = info->temp_max * 10;
>  		return 0;
>  	default:
>  		return -EINVAL;
>  	}
>  }
>  EXPORT_SYMBOL_GPL(power_supply_battery_info_get_prop);
>  
>  /**
> 
> -- 
> 2.55.0
> 
>

Reviewed-by: Dimitri Fedrau <dimitri.fedrau@liebherr.com>
