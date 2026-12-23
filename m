Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016808;
	b=n86f4e1FYbSuQft5SiBkB8zRi97bfVhQpLQV1dQOzvhTC1AHiI87uGUul01bgqPvR5ZM
	 itI0rWdI6HFBnsIidfkOWSgFWuhf/hcwS8zYLpsrx4DUmE5nCcL3egom8BCujonP2sk+T
	 Wm1MxW+SWjMuvXWU8CEKlo5BKIlCEeody2sO1RK8Cxw9cigyZ9+oRQe2mt01ddtg4id7s
	 lsaYp1HbpDVPc3djeVyoIqkxcUFqSNPH5H9FYPobAiDLeUFQ64/dq5r8cfpCGkoBAs3rd
	 ZKEdW6vbY4dlv/syKlmjsosetl58p6QWLx8Ezj09edUQu2DW10rPTraUh9egvcU7phw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5GnMgYDU3OJqst3VjMiAQrLxv9udL7AEm0H6cVoTkQE=;
	b=Y4SMPd7XpEi6ivSORAyVI9d2OXerlJhrsep4zWV+ms2u3LKLihqzwtG2RC7MNxEnKoq6
	 LAohwJZjaevxSgEtcqliAZvP0D1oWH0mCh3ix1EaIJj6/zBiYRzVd6lnD3/VExoNXL6W3
	 yPTNQ53JS5pO5If1eUc0p3nkaR+BVsF5QDklMAUZvRAFfHrq8oeSDc5W5C7ojUPGvUW+t
	 i5xdPZRldOHKkwx30uJNjlUnZQHndQ9f6OL1MFoE2t2o8Akw8OqXd5MsYGeSlyvAUFpPA
	 uImJrK6nUdnWM0LuiuD/1fKyCIDLplcgyQ9omMm4RGRn4xqBkULJW1T3O+qLE7cpj/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdDr78+7;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE69606A338
	for <phone-devel@vger.kernel.org>; Wed, 23 Dec 2026 09:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE69606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdDr78+7
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso13382175e9.1
        for <phone-devel@vger.kernel.org>; Wed, 23 Dec 2026 01:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798016806; x=1798621606; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5GnMgYDU3OJqst3VjMiAQrLxv9udL7AEm0H6cVoTkQE=;
        b=FdDr78+71e4n+PMGbmGk8L0r9lKTQkvFzGVtvNXhPkJLtHmSkRggALRd+MsS9ifIA4
         2tjxhOHbMsmkRPyMGIoNyB95m20/hyXPLP8YhN6vP/AntZb5sl8N3w4Y7oTAC0j04lEP
         +tAc0S3kjNoAmos80hJz3Mu48jnpo3Vor1tEPc4nALMAJn4V3gCt6pqFJmwJBXdeK5oL
         KXOqnUfP9DtYL5SeQVKQO9aywjHeGYnvIA2Chk72o3FYng7G2J3QL4O2YmP5Thnsww7w
         dnnub53nunuA6Wen2hzfnvqSheL/MdU5WLkRUtyiljlzmo/Z4S4GzXR95UE43dzO4tNN
         fH6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016806; x=1798621606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5GnMgYDU3OJqst3VjMiAQrLxv9udL7AEm0H6cVoTkQE=;
        b=RWN4GQ7ns9t3jkOm8I8P96J/9bflCrVyL+AH9Zex8i8uzcrsJOXK3FeAQ+nxl7EC0/
         d9i9TYi9eTRm+HX6dg2NSRAu1CvkuIOxGvWRy2eP2xiUumHSFCPVgoeBKikCMSinpNMp
         gT2BsdP30UhU9risoN+V/q30wq3x2w5Mh+En7mdIpvfdVmOg/i4T4XARGqIiWcQdnCJk
         izh+3TA+V/TQMJ7b9R79J3y6GIdySJcdRZEwBiO6XM6HUrxZRchysL9DrURMpO2uVHVQ
         5K9swj4hEahVVDDgMxJ8dxE6ksPWeYRHPILCbhioOdrGW1wMoncNrY724Ly57Exk3m69
         Ly5A==
X-Forwarded-Encrypted: i=1; AL+hErFbYKWfXAlvBEpDzqeUvB043fSeLVo3lRg9v1A9uh1fsBbZ2uuiCDQ0ESQ6Js+5rQndENceqEpKBNO0tA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtJo5Me834NwTNb08sz0obEjOPRqN/ZHTYjUgWHqcvQhTZAmPs
	J6+L87NJWwj7rDWuh02i6Raa/r6bE5eZLfA7/fXo55isXt/2Anj+Pva5
X-Gm-Gg: AZFdTZcEbD1yG8KTy/wJn6rgVeVqCtj9HLZh7WYo7EoC1wQsVFSocxPcRtqGiY95Fdb
	nQKxO70AivV264qaIRHbi3focISbkV0X+5aGVs5KEoeAS/KjOu/QINCVKn1ZeSbF3YD+O458FdK
	UdPMPHmG8CXnlV1TDxUUGsRPq3bV2yN9bfZH5tEOH8gsR7YmG+WVvMeayx/6lq2j1IjmPYkgvMf
	aVKbneWWId5VgUiAJYbWtuflmzsCBdO4yCC8Z5ZgKs8lyMqPr7apvSUY434TndoKmi/3TY3tOrm
	5EuOt3nQ6csg/T1TmOxO83G4keS19438QT2jhvoKmfedLc6g2ReO3vKdFkuenv8cxMdIb55mF6/
	MEf7aXiM2FRxfqGpX56swqq9rubGPcfV1NDmI7IJ7vvQJHQqucFCyMqY6h1Ek45Wk2vEoko2L5r
	uu++2XUEnhPMC20dKBhfnNlj+cNWElzKa5MRuXik0G2bZnpkpGxQUZ8i5g7vsiAo6DT1c0ynyEZ
	yD6fQWjy6k3xSkghWNhgO1slVDKKErNFdJruyz/LGc/9JFparhHGjzDci8JGzTHFR020Elqvbj6
	yx9kbe7/8hCwC0Zf2W6o1ctu/uti4FVKYs5lRh8tCLPlMtc0qCxGEiyknk8Sn1nwuWYZkw==
X-Received: by 2002:a05:600c:c107:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdcf85bd45mr74547945e9.1.1798016806017;
        Wed, 23 Dec 2026 01:06:46 -0800 (PST)
Received: from legfed1 ([2a00:79c0:ad3:c00:22ea:3d6a:5919:85f8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm345836635e9.14.2026.12.23.01.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:06:45 -0800 (PST)
Date: Wed, 23 Dec 2026 10:06:43 +0100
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
Subject: Re: [PATCH 2/5] power: supply: max1720x: fix clearing health alert
 flags
Message-ID: <20261223090643.GA101903@legfed1>
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
 <20261208-max1720x-fixes-v1-2-8fd6760bc8dd@ixit.cz>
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
In-Reply-To: <20261208-max1720x-fixes-v1-2-8fd6760bc8dd@ixit.cz>

Am Tue, Dec 08, 2026 at 05:35:47PM +0100 schrieb David Heidelberg via B4 Relay:
> From: David Heidelberg <david@ixit.cz>
> 
> Alert flags in the MAX1720x Status register (0x00) are cleared by
> writing 0. max172xx_battery_health() mistakenly called regmap_set_bits(),
> which writes 1s to VMN, VMX, TMN and TMX whenever any non-IMX status bit
> (such as POR or dSOCi) is set, permanently latching VMN and causing
> POWER_SUPPLY_PROP_HEALTH to report Dead.
> 
> Use regmap_clear_bits() instead, and only write to the status register
> when at least one of those non-self-clearing health alert bits is
> actually set.
> 
> Fixes: 4ad5c726706f ("power: supply: max1720x: add health property")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  drivers/power/supply/max1720x_battery.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/power/supply/max1720x_battery.c b/drivers/power/supply/max1720x_battery.c
> index 4686b871be680..7ce6aac5e4d55 100644
> --- a/drivers/power/supply/max1720x_battery.c
> +++ b/drivers/power/supply/max1720x_battery.c
> @@ -319,17 +319,17 @@ static int max172xx_current_to_voltage(unsigned int reg)
>  	int val = (int16_t)reg;
>  
>  	return val * 156252;
>  }
>  
>  static int max172xx_battery_health(struct max1720x_device_info *info,
>  				   unsigned int *health)
>  {
> -	unsigned int status;
> +	unsigned int status, clear_mask;
>  	int ret;
>  
>  	ret = regmap_read(info->regmap, MAX172XX_STATUS, &status);
>  	if (ret < 0)
>  		return ret;
>  
>  	if (status & MAX172XX_STATUS_VMN)
>  		*health = POWER_SUPPLY_HEALTH_DEAD;
> @@ -340,22 +340,21 @@ static int max172xx_battery_health(struct max1720x_device_info *info,
>  	else if (status & MAX172XX_STATUS_TMX)
>  		*health = POWER_SUPPLY_HEALTH_OVERHEAT;
>  	else if (status & MAX172XX_STATUS_IMX)
>  		*health = POWER_SUPPLY_HEALTH_OVERCURRENT;
>  	else
>  		*health = POWER_SUPPLY_HEALTH_GOOD;
>  
>  	/* Clear events which are not self-clearing to detect next events */
> -	if (status > 0 && status != MAX172XX_STATUS_IMX) {
> -		ret = regmap_set_bits(info->regmap, MAX172XX_STATUS,
> -				      MAX172XX_STATUS_VMN |
> -				      MAX172XX_STATUS_VMX |
> -				      MAX172XX_STATUS_TMN |
> -				      MAX172XX_STATUS_TMX);
> +	clear_mask = status & (MAX172XX_STATUS_VMN | MAX172XX_STATUS_VMX |
> +			       MAX172XX_STATUS_TMN | MAX172XX_STATUS_TMX);
> +	if (clear_mask) {
> +		ret = regmap_clear_bits(info->regmap, MAX172XX_STATUS,
> +					clear_mask);
>  		if (ret < 0)
>  			return ret;
>  	}
>  
>  	return 0;
>  }
>  
>  static int max1720x_battery_get_property(struct power_supply *psy,
> 
> -- 
> 2.55.0
> 
>

Tested-by: Dimitri Fedrau <dimitri.fedrau@liebherr.com>

Best regards,
Dimitri Fedrau
