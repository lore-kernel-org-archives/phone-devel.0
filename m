Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016924;
	b=Yx/QVNppmJlSM2sdpyUw5T9Komw3eL2I2iCdnqjeGNB0zlAfPPdR7l3s0Z7Wf7bsmcrZ
	 xPfki20QQKIk6JDJoqPb4RXw7KDVDoSI+G9EK5LYelMXECmXJgZkGBIS07Yz8sEiezt8M
	 TiAYliqvrkBya6QRT7LNtGxX6yERb+YMRI+J2RsBpbW5GKtjxexxlWBVrbtZA7VszniWq
	 aUkHC+OHt+zqsdFVYQw4Dz37NHSarXnr64nSmAsfgovmkVfYB62KsdGXkXXO9Di2un61S
	 7F4usG0t4zaYq5Jq+qunuhWyvmuraH0FXSwDH9tUHi9LU5ZMAoufzOX6AxEDt83WE+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=o0TvOVFwxFCpsY52Qd2di3+/4rgbdoq7z22ufcWGv38=;
	b=oxEJrYlkQIJnC7Sh0XfQUft8wGuy0QGQ+PCoEsjnEJ8Mw8D/JS7mfyXQ3vJNHpKmqq+i
	 L+DbyjT1FY3MQQ4+in5IjkT7+KztkXImP7p8+MKqO6uul+dfIQyWzbg7HC0Nf47FNVjS7
	 65zMCWFgIDlMmcjEqYRoS7Q+f094DbsaEq751iKrCAMCBxNENsP298Kt24dYbQeb3dfL5
	 yewEHoQfWXBHEsP4YOz08zI7haWuwQiu1RTB92ZCovSC7B7RXacFc/EFbZ/mU8zY2mwfC
	 y0Q6bImsvNgA4BXpWH73EeLq6NCZsoYNx82Z2LaiH9RUCKaafPN0R6hgQjVRHtb2Dtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5T1JzdJ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB53606A333
	for <phone-devel@vger.kernel.org>; Wed, 23 Dec 2026 09:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB53606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5T1JzdJ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so865459f8f.2
        for <phone-devel@vger.kernel.org>; Wed, 23 Dec 2026 01:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798016922; x=1798621722; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o0TvOVFwxFCpsY52Qd2di3+/4rgbdoq7z22ufcWGv38=;
        b=o5T1JzdJ0LafYSNEmCk6O47DliPJ7NDyseADMIP7ilc3rtJFRRvtkJHR+tYa5BAVNR
         gzHi3aMOHZX3PbHiHzFBlCbDpFI3VBMCxPjHfGyzWVriAhShjfFucCdWF8GSe7LO2q/4
         Lo75rJqdVr4NDjCE7fj/o/mlGJBbx+XAYT/YBHDsmK/XxtejWOIM7i9f8VMtXBw1w6En
         DxEfT2/7HP61LwzRp1AsBoSSK59KsuNaEQXihld4PumyLf4aC+9ppRJN5GUUn/2vmSdr
         BDAEAx85c2kLKxio43tUcywRvxr6gyBLNbxWHudqT3agiLCg5ZPkYdD4sF9GTPWDLnHI
         6tQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016922; x=1798621722;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o0TvOVFwxFCpsY52Qd2di3+/4rgbdoq7z22ufcWGv38=;
        b=r7fvkzEAhOIILMUu+zMvdfAnsilHs+vs63npPB31wce105G9aBmE5PhGERNLhO7W+U
         I0O8vpA8ml3/HcbOI2whqX5UT+1WFxS1UXuQlRglR1ba2vsX33rCrXYCtHYRIjrg4tfc
         y21wTAeX2a4lodibI6i//2PNVChfn2G7lIDrHEYO6KeUWGRwQcbGC9WYgXWGAdN2A6Ww
         PqIsn1b6I75E2x8nOrUWjNWGHvE8vVdgfF4lr0XL9xqrKEMbpJkXQ7NnhcvepCWYjMuo
         S885vtnvM0WphttxKVIv5/wglULYkGPy/R/vi1wZKVC68cKtVIYeDAioUHybAYO/V5GF
         dmGw==
X-Forwarded-Encrypted: i=1; AL+hErEVLIxdb0JaBcQWPuKl+Awy8giV18Zi9GrHaUDfjQn0QX/8xwm/sxt+NmPBK/0N68ifv5HUqHFGQ8Zq2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFDWA+eirFVZn8hkW7xX+zOXOgNdeu8sKyqvjUmaYeBeg2YLfNg
	oeJ9soL+qhViy9B94cp0u9ZmZPLOMhb+a7DQZElg2bTh88sHyqJKcKUM
X-Gm-Gg: AZFdTZeNMrvQ3gEx/6oLQ5MrtH0C9nq5Tqf77s7OqHSlfQYVM18Ctqo0/ZsvgvoOY8j
	wpsS84CZ7BAaT+SblNNQIR8vKBJ+JNBhGi06m55oyTQY2wrwnyLuPCLQwNtFqJyGpNQYJgzNhPK
	6rxJQ9CTTSVvzs/bHnpvj7HA5tEmO9VghGvJIujR4BP/IJqQyz0WQAdjsSrheiBwquOXf3WuFCZ
	2OqZj3ZzRg28UmDrnMN4RDRLz813nXRjzhigdiz3ae3HLEfZ+TfWmFU/yfOvfAUafCk4V0dW3Vq
	aaIHuPKpLMsfI3NcETPNBY4p+evYotpFr4OmElGZounwyCBwQUFz209+mVL1iRBzg5JGsSBSdJ5
	2R2g33/zJUkdpYxyhtN4qpEV2ghuvLf1zHB8r4pbOL/x6jiwbIf/JSlqQ1fsjaDHBmKVClv54rX
	HLHVje4UIiKcJe7+JgMKKFqR7fXs8uzoKtmDkuE4WUKgjyBY3nLEdKsiSE1jqdiON4G8kLfg2Ky
	/PqzuaMDHRWnYj5zdH1CUwIEPMdG2sipS9UiMrGMfijll48MlGIeNwoOFQBPyKVFtRx02wSgml2
	jwBkv52VZtNWGwy5KHGbCPsaYoZtFOrlyPtuFak3mI0c+DI=
X-Received: by 2002:a5d:59c3:0:b0:4f1:4989:6efe with SMTP id ffacd0b85a97d-4f1498972efmr725561f8f.16.1798016922334;
        Wed, 23 Dec 2026 01:08:42 -0800 (PST)
Received: from legfed1 ([2a00:79c0:ad3:c00:22ea:3d6a:5919:85f8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm29783405f8f.17.2026.12.23.01.08.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:08:41 -0800 (PST)
Date: Wed, 23 Dec 2026 10:08:40 +0100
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
Subject: Re: [PATCH 5/5] power: supply: max1720x: use FullCapRep register for
 CHARGE_FULL
Message-ID: <20261223090840.GD101903@legfed1>
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
 <20261208-max1720x-fixes-v1-5-8fd6760bc8dd@ixit.cz>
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
In-Reply-To: <20261208-max1720x-fixes-v1-5-8fd6760bc8dd@ixit.cz>

Am Tue, Dec 08, 2026 at 05:35:50PM +0100 schrieb David Heidelberg via B4 Relay:
> From: David Heidelberg <david@ixit.cz>
> 
> The driver reports remaining capacity from RepCap (0x05) and state of
> charge from RepSOC (0x06), but currently reads CHARGE_FULL from
> FullCap (0x10).
> 
> Per the MAX17201/MAX17205 datasheet, FullCap (0x10) holds the
> instantaneous empty-compensated full capacity, whereas FullCapRep
> (0x35) is the reported full capacity paired with RepCap and RepSOC
> (RepSOC = RepCap / FullCapRep * 100%). Reading FullCap (0x10) allows
> CHARGE_AVG (RepCap) to exceed CHARGE_FULL under varying load or
> temperature.
> 
> Read FullCapRep (0x35) for POWER_SUPPLY_PROP_CHARGE_FULL so reported
> remaining capacity, full capacity, and SOC remain consistent.
> 
> Fixes: dc90aa3a72e6 ("power: supply: max1720x: add charge full property")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  drivers/power/supply/max1720x_battery.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/power/supply/max1720x_battery.c b/drivers/power/supply/max1720x_battery.c
> index 0e4bb44de1039..a76c6642f5291 100644
> --- a/drivers/power/supply/max1720x_battery.c
> +++ b/drivers/power/supply/max1720x_battery.c
> @@ -48,16 +48,17 @@
>  #define MAX172XX_DESIGN_CAP		0x18	/* Design capacity */
>  #define MAX172XX_AVG_VCELL		0x19
>  #define MAX172XX_TTF			0x20	/* Time to full */
>  #define MAX172XX_DEV_NAME		0x21	/* Device name */
>  #define MAX172XX_DEV_NAME_TYPE_MASK	GENMASK(3, 0)
>  #define MAX172XX_DEV_NAME_TYPE_MAX17201	BIT(0)
>  #define MAX172XX_DEV_NAME_TYPE_MAX17205	(BIT(0) | BIT(2))
>  #define MAX172XX_QR_TABLE10		0x22
> +#define MAX172XX_FULL_CAP_REP		0x35	/* Reported full capacity */
>  #define MAX172XX_BATT			0xDA	/* Battery voltage */
>  #define MAX172XX_ATAVCAP		0xDF
>  
>  static const char *const max1720x_manufacturer = "Maxim Integrated";
>  static const char *const max17201_model = "MAX17201";
>  static const char *const max17205_model = "MAX17205";
>  
>  struct max1720x_device_info {
> @@ -427,17 +428,19 @@ static int max1720x_battery_get_property(struct power_supply *psy,
>  		break;
>  	case POWER_SUPPLY_PROP_CURRENT_AVG:
>  		ret = regmap_read(info->regmap, MAX172XX_AVG_CURRENT, &reg_val);
>  		if (ret < 0)
>  			return ret;
>  		val->intval = max172xx_current_to_ps(reg_val, info);
>  		break;
>  	case POWER_SUPPLY_PROP_CHARGE_FULL:
> -		ret = regmap_read(info->regmap, MAX172XX_FULL_CAP, &reg_val);
> +		ret = regmap_read(info->regmap, MAX172XX_FULL_CAP_REP, &reg_val);
> +		if (ret < 0)
> +			return ret;
>  		val->intval = max172xx_capacity_to_ps(reg_val, info);
>  		break;
>  	case POWER_SUPPLY_PROP_MODEL_NAME:
>  		ret = regmap_read(info->regmap, MAX172XX_DEV_NAME, &reg_val);
>  		if (ret)
>  			return ret;
>  		reg_val = FIELD_GET(MAX172XX_DEV_NAME_TYPE_MASK, reg_val);
>  		if (reg_val == MAX172XX_DEV_NAME_TYPE_MAX17201)
> 
> -- 
> 2.55.0
> 
>

Reviewed-by: Dimitri Fedrau <dimitri.fedrau@liebherr.com>

Best regards,
Dimitri Fedrau
