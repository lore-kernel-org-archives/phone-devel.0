Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425186;
	b=jb5N0oKD7H+yQSzK8LMOyBfo7Ch4d2U979Ldw14ssAV/y5oOWk4dxKTTXovGUOeYvqYF
	 dNvvwAYkLjngSKej0AMHfzZxAwm2mmtRGr/qQsmNP4nTaR+hE4XdusucJ0nNIO4tZD+Ai
	 Q5ffcEuj+Yj0TS+eKO12NDJTirYESBk4r01JKZAB3IXMwPiiAh7r2ydoBqHAybEwnM/VR
	 96sRw8nqyN4fVcE/JZY6NYfA5ErrLHqFBV33vlpkrEWIauQjvrM6GbPzWCBvUqt+ZD5NZ
	 79JyZ831stFvzzGLQ57jsG3JLb6BZH/9Bn8w5V8U29FWmpU0Bi1bDHHfbhbbzpyYOmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=plWDD2ChGl16Wol5CgEWRViGHfssXukInhiLmib+RfU=;
	b=SUSlhGSId/PFTSmbU8otTMr7n/lga5LTcjUdm9LlchteYd6McIJlWFynDrdolUKM4dzg
	 MMeri5rVunb1/kphIoyGDpDYuzSxJeK7wxI2DQwPr/vV8xOAxhi7r0/+oK7/muIRRz4Wo
	 Lxz8JErTO9CdK1xcDJA8b4WrsFvuPkn9YBG+AoiE9t8tjndO3hfoCtdciiJUyrVVGbwce
	 uy7TETYJGcj5AJFZVk8cFCfqg5A/XaKtI3qEB4O/PW2uEH7uAU7gA+6JfOHKHqB/50Ht/
	 UamBBYSCbFSmUDBC+KD1KKGu1Kxyz/3JwkeAQ0K+FBeKk3bN25aHJOfMBVBd9xu2apw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw9klONe;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03479606A684
	for <phone-devel@vger.kernel.org>; Fri,  4 Dec 2026 22:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03479606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw9klONe
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c07c7306e1so1349059e87.1
        for <phone-devel@vger.kernel.org>; Fri, 04 Dec 2026 14:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425184; x=1797029984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=plWDD2ChGl16Wol5CgEWRViGHfssXukInhiLmib+RfU=;
        b=Kw9klONeT8C3Plw9kmaHGPrto1Nd9XfC8FCeY4nSksO+1nOLt2b8peTTopeFcoSOJ1
         4luVyyvZqtml5Ex3KoskUmSkc1eZ6TQg3tAwOCDTm9snm33xavYrh+vMs9m7KAyafVQC
         GIMyrV+URMJCZN3SKtZ9t8yUmlWzA3DMWhmwI9MAHuKDZi/rWNTKja+AR9KsYwDpW/e9
         o8T42lxWefPoWGylb6bIkensnltNL7xJk+RENBSplf6fUiyQGEN5hcBUtXjvqfdoqf17
         wW7Bh2I2NCaa1vm2YHsx2YoscbsyvnfXU+zvSgaC4oxuVZ/OifsKMXRX3nysFtD4HZaH
         0q6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425184; x=1797029984;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=plWDD2ChGl16Wol5CgEWRViGHfssXukInhiLmib+RfU=;
        b=kcwLtR3F2Nwwdck/iUKqQSw/Lscw1VOH4goKCzObVQK4p06sBByhYhg7o4UwOV4WWu
         s94OMIduMsmNfeLq/DKu8f12D3f7sYl8Fbz0JFdSgE7ByvnVY899I8zQ+/6RvlGmXu2T
         Nz2tBwJuu0pLgXq9Som0QDc8VlAyoADaJw7ClcNr+eqi7OGph8yfjh0uzOfpwIPWDJDX
         i9zm3kktd4B2cFX8rqchXlwcFEsVaYgCNfqDGRWXRilJZTtzGnvezoGZOPEW2r1TOSTP
         TlBq39szTw76n8IaNYz5J27hRLoSNeFbt9h79rnAIcxOeC4/Q7gLuVALAWT+2SlNtI3x
         Ih7Q==
X-Forwarded-Encrypted: i=1; AL+hErGIQ4B6kM82DNPVT8GCsAg/YU8S/DvG6yUK4hsmppEDzZcT5oA4v5quK+kAefG1Gdu27l4ijhrO1WRi5w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZEAgFmn8AckucmAXHWcORbz0txr89mBzS0CMg4IvNCw6RU3Ys
	vjahULVamSIZIXz2xAENmaoM7ht/DcsehtnoVj3Xdje4d+rZePxdhruE
X-Gm-Gg: AZFdTZeIR5LbnIwoJtJ6gCb7LeoA27JaIx0lO+3m0cqvSIUGg7q1dNX5Xp3HWox8dAq
	EGou1USiMkSKTbgKh0r41BBREAjPj014tbhLou054fZJ3CmuQk9lt74cS++4NxRgNt7qYxMhOBe
	mIB+MLMkT/Y8KhUXgqnjZF9BcU62LgY0G+NQ3RGCkJsHm+3NineLRY/fw8Oq7wt6OxrwVPanYqx
	7thu07tQDOpjfJrFgSc2oKS6t4UL8huPu9vE5vU8nXt6mwxlAUM1Z1Zcv1UbqyYG+DSIfOfuOcH
	sAK/Pcvw1rwMP05E1FZYtXbY3Xb0sZdiCh65nVZsDTK3y4Zx4T8mulY7xV1x1yLSRxBve+o8UKB
	Q38bB3tF1PJ/drCuwbC/IwLMLg6vp9eOKb4XHVdtpClIn1n9X3UHRE9/TEmKaXqteOob7RWYbmL
	z5TuZ6wigJpa3moEuALWOt9N2I6i1OpexHB7Q4/f9RNpvqC5zTej6rSSQSZBCVyul/j15GXKNqA
	Oyo8c6yHPoOHYNC5Xtfge3I3BZGshA0xhhr6J0ERnMUYTx4chfDW7Pij69QcS1XzQ5Syhw5A0A9
	o5PHZBrseg5CWMsUvWTgbHwhy3MqTrmFmoEJKaCv6cs44TgoRvvgkFugXB0hCbKsCuNNsKQJh0G
	4I/L7ewpfScue1KEZRS2w5ecT6E05eTqW5kHasKOLdlAFGfacCeehwO/U8x+4kiGBE0nLymjfyC
	WUxozOzwfBPYkMrLkyFDsC20t21MI6Ts0=
X-Received: by 2002:a05:6512:3402:b0:5c1:ace3:1297 with SMTP id 2adb3069b0e04-5c386186ff9mr943594e87.30.1796425184010;
        Fri, 04 Dec 2026 14:59:44 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8947fsm982107e87.55.2026.12.04.14.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:59:43 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: Casey Connolly <casey.connolly@linaro.org>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Robin Snyders <robin@snyders.xyz>,
	David Heidelberg <david@ixit.cz>,
	Richard Acayan <mailingradian@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] arm64: dts: qcom: pm660: Add the charger state change interrupt
Date: Sat,  5 Dec 2026 00:59:26 +0200
Message-ID: <20261204225926.630082-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261003-qcom-smbx-chg-state-change-v1-3-fffaef446932@gmail.com>
References: <20261003-qcom-smbx-chg-state-change-v1-0-fffaef446932@gmail.com> <20261003-qcom-smbx-chg-state-change-v1-3-fffaef446932@gmail.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Oct 03, 2026 at 04:45:23PM -0300, Fabricio Akio wrote:
> Describe the charger's chg-state-change interrupt, as the vendor device
> tree does.

Tested together with 2/4 on a Xiaomi Mi 9 SE (SDM712, PM660): the
interrupt is requested and fires on charging state changes.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (PM660)
