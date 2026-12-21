Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.215.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797829621;
	b=B9cBfPZevEizzHjurSbpxrZHwUn2E+iJqelfCBqxGfJnd3pp9OuzizYFqROT6u29Abtp
	 KFLfs0S14tw7BumtnKDaw0Sc5MGnTzkRKONZGtk5Ior0JDz6Tb2sYpc+c+TmdqJ27PoQt
	 LnO1Q/Vm8LQyAgZJxJ0NYEqh1ql/Kq/0tLcwJJ/3+Zd3F2ovJli7Z9EkTSEBN45R2YZhR
	 LJQC/+OsF/wFJuAPCOtGZ216MqJ06Kht3Q31MBEldsZyr6XFsGOAq2DYJlnw2dYkC9cKM
	 kgDEdmryBb5IgE87t+9AAmwJuvy/m3nZR3k1ulHHQGI+qwc3ojhQIX3LFGp+uxrB4VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
	b=4ka37WS1cHSP6ShqFuFJGUhLN6jwMWEc32/eIi9LgCmHI9sT1EA82gs4UNsT09FLO4rI
	 poXXyThEiQVqVm4jd5buMR2Bb8pBeUwPhx4zsWnB7u3BaDy+nbUpnSEenGSINXKRs73qy
	 CZ49kWIBEDM2iKpqthpTQ2JkFQgToJfdbvMe9U2OIh+Gkv9mt96DR/o0foZPXZ7nMwUX5
	 W6xMfnehBkOX1vjkl9jch0yjBvNbLJBVvBAuIaCrLDncPBBZKKl+H4J3yxSApDn7Pn5qu
	 wz3GVW9f7aGszPMM+pBeW1yeh9nw2WengKECrmM7S3K+IaE0BFLsle1LCB1wVXKEOhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V++xSQ5A;
	arc=fail smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA75C606A333
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 05:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA75C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V++xSQ5A
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso1963243a12.2
        for <phone-devel@vger.kernel.org>; Sun, 20 Dec 2026 21:07:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797829620; cv=none;
        d=google.com; s=arc-20260327;
        b=jDvIHMhGP7Iuesx6QmDJRb7DTwSjc0cSpXiyoJn3EdNBvebMY9GVI0Nd7hEnAF4bD3
         NuoJH/etcX1HSzRU3IgT68zEVll2OTFvSEUPMCwwFdhCtBTW1YKE9fGPPywOaZ83Wlny
         +uFA58LfMgFk0gPE74qb2ISxH92Dd6oacS5f7+nfx/oiRFPNnR7be2SrP5JCt/sEa/y3
         7DlwcGWcJ9xyCfmJfg5oLG9qnT0px0UldWyBicJM4o8sQO5ho1Z7XbQjxmbAonS0MYvP
         dW0asW8SCQiDzla9u9iN+ZkqGj1sBZAx6be0HCaw571pfPwQJ/xLIzTHd6J/jYYvRTpT
         K03A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        fh=ShYYLqCTraUDeOmrB7LX7g63gOXQyRblwMPFhHHjg0g=;
        b=TYY2q17jQOs91gAaaYj99+SIBtIYMlSliSU1W4dDYNnUXmJmaX+xpVAiiNc3XLXCN3
         Peovf/LVJxrCVIwQrJaN0KgifndBCCdm1lx+bg8gG7dBt2fMDGoqZ1cXibkt3dVU5ULA
         Gxk6Ib5EsHMBDrB+3Jzh4P0u0id8qe0xNV5yRJGXsR3uR+nSH57Gncx0sT3HRNtht+Mb
         oCx3d17qVc/r/Is8iPDEFcRbwDq5FiV6P/ITgrcoOSJlR/HEJiYyH0fsicrOh2I1j7Gg
         UKFD+cd6z70WXSU4k2MPV+M2X5NT+VmztUukeiAibHfIZZPSBIzVOsRZGIiimcManC4+
         U/zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797829620; x=1798434420; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        b=V++xSQ5AOUOnRtDX9cebad593MSM9HpalSr9NT+IbUFNj7sL09lqkOK6nEOieP/XVn
         QqxpRHsuRUfhXTL/xmX/+qAyscCl+WIQIcLLAM4QZXvoRdobFIsQVl16OBKXalEVqyhv
         3W5LqnV6lED7LGljj8EI3w8jEIYnx7Aelel5GTNjw8sqncWrscEoyc9pajjolpenNyUh
         +DhgMi75RCt9SrRHhaJO5q3i9ivbBolosK3qSt+QYeZYxxbOPmZfRW7TU/toDQHqvh1M
         Gwnt71bTaraCvIALni8DY3P3IT38ejmt0JNwLt+MC/JCUik1vcYxRAZElE9Ql1OF4VC7
         xbOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829620; x=1798434420;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        b=Peo/u2rjdT8XGsgvC3wbKZRNHhxPBwPIM49irgptHCM/ZWE2VOU8bOyLXyxVi6k9Wz
         e6vguKDXxuyLniDLBPtAEATB0h0MkP92LW9FirlOyO3dgd202vmUVYfGYwFmLPJM4HMa
         ViATxi8fn1bTHLpF0THfpIU1bBMx8BEu7SM8/2LBp5uLRbODxSB/v7i4w23IxUgJxK+S
         bycjFDjCcGI8oYUprjyv8nNrGoz62JVlQreH+vS6ljLEfBOyMKlGWJfr7IZL9EJPFEmi
         D7o/ys+D8w13N+ZuNRJo5d/pAhhFTYA0yO0KiZ3EspKdvXMSzuWP2C9aoT5a3qIMBzWg
         vCsg==
X-Forwarded-Encrypted: i=1; AL+hErH2oLgUkVKN55Wp6d3ijhIJ2G647GEPehR2L8mRoP2nUMsxBVpmINdwFdHJOB7+F1/VETh3IEglZK6QdQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHVUTJxZvO92zgZS8nv+zYiajVJQpwp73Lzs8zFXzWePpUEX9Zw
	7VvP4oSU7YWzmhmuM5fZB42R0K32w3z0PalSROH+sdMNFCisOLqr5u5RXnSdNcFmJOZbj5ZUZAy
	sBYsC9XDShBVY9bnWIYqi2fnSmmJJBJw=
X-Gm-Gg: AZFdTZf5g/Gn/pdJMqas6+1Wi60j3YJMbrv5lx4Zrr5tfvvoTOeNKJHy64rJCP9gzn/
	6RM6kanfyTv/C+nCaKHHC6oDh9I7Rbzx057mmc7nYY0e3SZO4h+Y1y3PD1Ncp6zbOQso9Zf68L+
	cRuc/Gr/30X8PhOYBafu6vgBZWyASZlz72NJ3quVmNH78XMM1OSyvU6IQELXAv8XieuqCJ6vNJP
	bYu2eP1vgzgKn1bSt44oUu39AiB/AeBDpTKF8qIx7s5FKBl/aXyNH4yBsvXD2Pc8zXQ5dPlyI4w
	upYmL7zfSBqbYe7vEgML6Mu0GVeWpMjq6ImbErcF9V/WI8uR8X/igJA8Z7TCkTsdGeNcBAguxNl
	tqjo7DEeXBHbUoDqt8F1FD91ELH5AH8l8C9JKM+DNN3quS0XM3Ztbp2vDP9RzoV++VvN0ZzrQ9C
	EDv50gWSlkE27nl0AE64vpdTmSvaICGC7ROJIk9MpnCWX3cfPkU0ZDrx7qYbIIgly9TwmPiQ==
X-Received: by 2002:a05:6a20:10e1:b0:426:56f3:90a with SMTP id
 adf61e73a8af0-42cb399a957mr4945480637.2.1797829619950; Sun, 20 Dec 2026
 21:06:59 -0800 (PST)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com> <CAABR9nEAuzR=4fW8y_Z9PGHgq_JuEyFecj6B4YVT0dDLg9vCQg@mail.gmail.com>
 <20261218130249.1221076-1-venkat.yadlapati@yahoo.com>
In-Reply-To: <20261218130249.1221076-1-venkat.yadlapati@yahoo.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Mon, 21 Dec 2026 12:06:48 +0700
X-Gm-Features: Aa3M54r8ioGfjmdSd6dcQH1b4qys2k_QjP9hTMuxtMdeopIchIlmUscqmfpusrA
Message-ID: <CAABR9nF6EEUwfVK62T5nqZy42Dvur9u23bFYq1Mo+gQjmVJJqQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/16] ASoC: mediatek: mt8192: Skip audio pin states a
 board doesn't define
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Chen-Yu Tsai <wenst@chromium.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"

Hi Venkat,

>
> For v4 I can catch a typo where it actually is, in pinctrl-names: at
> init, dev_warn() for every entry that is neither a known audio state nor
> "default". Would that work for you?
>

Sounds good, please go ahead with v4. I'll review it after Sashiko
has had a look.

Best regards,
Phuc
