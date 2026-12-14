Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218982;
	b=FM7oPA/K0ggPE89jwi0aurCSs6xgFQb1myxNDs6bzpHESefU0rzUQ7RSx2lkBH43J++0
	 a8HWNxGmREgS962gnL4HufOfOvIrEBMFgQ0zhhd30/52FLvs1/G6x1CMCMmCdtrgUdgwC
	 r9G99/rNbpv9RXPVHPOclc1KoQkjVtDZBvcIEfDYoGN3+RZhGxfssMNTuaiAbESNLCt+t
	 WVgcY2h0ie2zQWHMMdYOYfho3s/L6pDT8h+N81JLxiTJe8T9PXVmV3w9u9NWojoS/fEs0
	 t8c9JZBxiLOUvbyzL1ExBR+2OhLAtP0hvhwJvW/zrv1kNWxLOY6jt0dh41Gc5yrmp7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=eVxNWHBZWEGTEbgJKM9kNR4juYd/bx1G7/axFZuUyaQ=;
	b=03/Ii4nls4Ij+Afpe53RZrtgoDMKFbDEcRj2ZRs8j6F7A6u3QcGoJVbIrL3lD0uyTZeN
	 zo0JkEILuMIBs4hKPV8XzZuVvmFZkiKqd01CDVBf3NaVCW79T7NGH5GGH2TK/0LvGgaMT
	 zPsKKBiaT6NJNN3++hLTT7oJQGI5QqnUqYfFaDvM8L469O2Cga1UJJe4j6/wDgLwE9c9c
	 s1saEOT7XSupGHhVA8srl6aN+tZjtOac3POxyeptymDlzC3Myjgn51vUkcWnfYBEt40Ns
	 suUAoRDKkD1DA5CkwQisjHKVHnXHuRw/x82S4RL7CP1ESQdy0PIXsOObU8NaUqiWmaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="adUpz4r/";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52352606A32D
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 03:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52352606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adUpz4r/
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a18d15c4cso756344eec.1
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 19:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797218981; x=1797823781; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eVxNWHBZWEGTEbgJKM9kNR4juYd/bx1G7/axFZuUyaQ=;
        b=adUpz4r/FgaGFdzPu+8CYpJXN+tkuUHJUZ9dBKxkcomceJ7P9lvPT0OICABuXnzepJ
         W0BjerABskYt7HHTEhLbF1FWibAsSxwwtJEHWRpw9uJXKrjjcth1CYgLeL40wUwbUXvs
         Zl7mA/HGq9MjTlbGCP7ysMXXSrsE2hdH+FACVpUg+y4QM+qvjSplBwvwvhJK93ZCISxK
         nlpttc6Cm2TrADyYT4qZ9kC9mGlrIkyQYXXK/flhjaaFbXNL8/zBT11uSL+hXXh7lSNI
         wjsG+JiL29mCM5CV6Zn1UkEeHWAdI8Dt379ghXzviDxIaehTr9+dtu6u/RfEJ1sC09yk
         85/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218981; x=1797823781;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eVxNWHBZWEGTEbgJKM9kNR4juYd/bx1G7/axFZuUyaQ=;
        b=Aqucd8u6oFfmuOqAg+yAaHwblqFVJxKRDBdmTD19Mb34ktXIA+yt7Rk9Ftx94+87Lc
         +to+iIoVpLYZlJfccsWuBgnsLbyBbw1Fs6zj+A2Llig7NEzp+rU7M4oOqQNylAtjDpTJ
         Aat1Lhp/B5/5JUuZGBX/8LNkati9Svei7v1gpPer1A6sd4uizKpuQ5+0EzPGholpnrKl
         onUez6Skra7jQuEmHy4TuB+jka9eEDCzNgviWzG8HD1SWlhG5lGFGwG7T4N+doa5AzQl
         E9qR3G+zZuEE6cLQicnuxf/YEF2mIo7cyoCND31JTwpjRhobcPIqXkF2Dukr9rZbfsG7
         olGA==
X-Forwarded-Encrypted: i=1; AL+hErHV3JN/zXx+k55gBIgj+LN9twk5/yWcGCrBT0b45o4KTwy3nDmiaMqTpLC5p4GHhtjSxLdQP0SbPsJJgg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGAPjtaHJr4jE+CCbIXbuZvJ9qX5e3RtvByp8aRoL9yYpaX86YJ
	9+lYDVXyOxthWQI4h0EiphaqKRu/X00cNmkanatQgj6l7NO5hZJyw+NI
X-Gm-Gg: AZFdTZfQ/PYDP8GEdvErKcPSVSIilWzCxhrJFF3HEyNQAzwGf+JcjGQ3p/UFQ82e1n+
	sQaY33VYdOUHD+P2NlcEA3i/QsSyQcOPl5NC5KMx2CfF6ovdRJs+1wWRtTPW6MH6GUzuxn2LaFg
	KeTwhtW1jXz262IEGqqeU4JgZk7SM3YbcWezBAPvYXpTpGa6fwy1e3YtYh1yAbnGf/DUnCkxdmN
	UgXRWEXLmtKcLRMZ4gZPXF5THuwzO5kcl54sSeMY6V5bOXHO+7zsU6+Z5TCFgnQp4yxSuZupJbA
	Xx9MJBT6DW/LvrZmaTCxELnoRuteEHbAuTp02gjue9m/yPYEdib/3nia1llAVsvZZuHeadtwSan
	CppdgxDz1WhMxMc2VtaddbVmtuHDo9wJozS3m1cjCsMIJqcIFALoxmJknaJFPZYreXAHX5kQOPY
	eXGY0Q5chPf1Q2Wx9cjoKidxynhQmQLHieCzk1W0KZ9eGwEnEgkPrJ9ywQtjUjknlAlenx6ynNp
	2ByxKia1a7N60ORorYCxdh9FTYKYyelHzEwYxF9Ljnr206ObBs3/nweFZSCZXdTNxr/JXEdbxnH
	HBj29Aue04PPcucY8rB0az3a36f89/J2ZcSdjhtM4RswzqE4AYe7d7YCHHapndBSB25e
X-Received: by 2002:a05:7300:ec09:b0:386:b950:6ed with SMTP id 5a478bee46e88-389f6479526mr7600831eec.38.1797218981314;
        Sun, 13 Dec 2026 19:29:41 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm26598971eec.7.2026.12.13.19.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:29:39 -0800 (PST)
Date: Sun, 13 Dec 2026 19:29:39 -0800
Message-ID: <5e37b9c6194e0ad82890e401e72f5e85@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Job Noorman <job@noorman.info>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	~postmarketos/upstreaming@lists.sr.ht,
	phone-devel@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 2/3] Input: himax_hx83112b - Add HX83112A support
In-Reply-To: <20260821-fp4-hx83112a-v1-2-474941bd8860@fairphone.com>
References: <20260821-fp4-hx83112a-v1-0-474941bd8860@fairphone.com> <20260821-fp4-hx83112a-v1-2-474941bd8860@fairphone.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Luca,

On Fri, Aug 21, 2026 at 09:12:19AM +0200, Luca Weiss wrote:
> The HX83112A touch controller works nearly identical to other supported
> chips, we just need a small dance before we can start using the
> touchscreen.
>
> For that a new 'init' callback is introduced to facilitate that.
>
> Assisted-by: Gemini:gemini-3.1-pro
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
...
> +static int hx83112a_init(struct himax_ts_data *ts)
> +{
> +	int error;
> +	u32 buf[2];
> +
> +	/*
> +	 * By default, the chip boots into safe mode. We clear the FW ISR
> +	 * register and perform a second hardware reset to boot normally.
> +	 */
> +	buf[0] = 0x9000005c;
> +	buf[1] = 0x00000000;
> +	error = regmap_bulk_write(ts->regmap, HIMAX_AHB_ADDR_BYTE_0, buf, 2);
> +	if (error)
> +		return error;
> +
> +	himax_reset(ts);
> +
> +	/* Give the MCU time to reload firmware */
> +	msleep(100);
> +
> +	/* Enable the touch algorithm */
> +	buf[0] = 0x1000748c;
> +	buf[1] = 0xa55aa55a;
> +	error = regmap_bulk_write(ts->regmap, HIMAX_AHB_ADDR_BYTE_0, buf, 2);
> +	if (error)
> +		return error;
> +
> +	return 0;
> +}

Could you please add a small himax_bus_write() helper alongside
himax_bus_read() and define symbolic names for these register addresses
and the magic value?

Also, does the controller stay powered across system suspend, or does it
need this init sequence again on resume?

Thanks.

-- 
Dmitry
