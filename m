Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.245.251.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454607;
	b=NGoN8YDOoE0OgOowxCsjG01KkF7JYzoqk92d+YgEmb4TdyxiAkkmVEhWibQO+W8kWM4L
	 VZF3wMgQQzl2BjRCMicg+d+RmXWhV4Gul8x3zhtFP3HXehLTh3iIYFysQZiVesmtxnAlK
	 gA0lymc/8MVevH1Gg+eUncU7xFAAEjIzKcs5RRi6bm+v+0etVw2W6mPfD3ZzckmcElSR7
	 xLKRfM40reQRu9C1YpOb1agzwlkI7eF56OjSvwbSiC0mfaOWo94mJDNza3mK6/tWj15Fn
	 Agh4WsnslZua1o2WUY2l70xZC9mDmlnIeL98qblRHULSawaKwYBHloA2N79BfiX+JfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454607;
	h=DMARC-Filter:Content-Type:DKIM-Signature:Date:Message-Id:Subject:Cc:
	 From:To:Mime-Version:Content-Transfer-Encoding:References:
	 In-Reply-To;
	bh=hEbfDg1+Pf4mcc6xt2EgAy75aICGQb+hML36Pc8C1GU=;
	b=XqhQv2n62giHVhr5DGzc5w0ogDuU8bxRwU1KVR26gJ8RcFZFJgUTPfzId0v2GTcn9zA+
	 e+QgB2t+qO4GwdWiED0tS2PC6RQ8XLabsEefaXS66kimsjdi6krf7NFgVePQJhtKaJueE
	 QzXZW5whurtIMozTCJLvLA032wmK/9ao+sBNSx3m5KS7iJsZ3OMMfQp4qAdGwRG/5oCeu
	 en5xHhNofIh2dLN6p3mQOs18RNKeOM+QeGt1N7HY0XSB6F7g9Jb/+FNCj07kAI1Ezg2Lm
	 kFVAoFYMO//LscJhb+9CRw2YUz0HkmKkiIRoMm3bZye/x2DsRT1Wo8/BXbxOY2e2VLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fhannenheim.net;
	spf=pass smtp.mailfrom=fhannenheim.net;
	dkim=pass header.d=fhannenheim.net header.i=@fhannenheim.net header.a=rsa-sha256 header.s=mail header.b=7A36DvH8;
	arc=none smtp.remote-ip=188.245.251.181
Received: from mail.fhannenheim.net (mail.fhannenheim.net [188.245.251.181])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F6760A2637;
	Wed, 16 Dec 2026 20:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F6760A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fhannenheim.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fhannenheim.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fhannenheim.net header.i=@fhannenheim.net header.a=rsa-sha256 header.s=mail header.b=7A36DvH8
Content-Type: text/plain; charset=UTF-8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fhannenheim.net;
	s=mail; t=1797454595;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hEbfDg1+Pf4mcc6xt2EgAy75aICGQb+hML36Pc8C1GU=;
	b=7A36DvH8vX8e1jOx90Ib2GTuKRBiUl0s/I9SaGNa3BpvcDwPyff4+aMrPwBJ5blh0uuXxZ
	60f7jDzIIdnXYL9HK18pa926riNRoFaYSH/bOSSDvC+R56zGAMesci5/Rk54i+ogWZDTAn
	OMuyRdImRiDhonbEcQ1+2iB5s+wzQ+U=
Date: Wed, 16 Dec 2026 21:56:31 +0100
Message-Id: <DNMGH3VBXIDI.1M6HEPJQQQN00@fhannenheim.net>
Subject: Re: [PATCH RESEND v6 2/3] arm64: dts: qcom: Add
 sm8250-oneplus-common.dtsi
Cc: <andersson@kernel.org>, <casey.connolly@linaro.org>,
 <conor+dt@kernel.org>, <devicetree@vger.kernel.org>, <drgitx@gmail.com>,
 <jf.bobier@gmail.com>, <konradybcio@kernel.org>, <krzk+dt@kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <phone-devel@vger.kernel.org>, <robh@kernel.org>
From: "Frieder Hannenheim" <mail@fhannenheim.net>
To: "Jianfeng Liu" <liujianfeng1994@gmail.com>, <git@fhannenheim.net>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
References: <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
 <20261216140829.3579858-1-liujianfeng1994@gmail.com>
In-Reply-To: <20261216140829.3579858-1-liujianfeng1994@gmail.com>

On Wed Dec 16, 2026 at 3:08 PM CET, Jianfeng Liu wrote:
> Hi Frieder,
>
>> +			clocks =3D <&dispcc DISP_CC_MDSS_AHB_CLK>,
>
> I hit an intermittent boot hang on a OnePlus 8T (kebab) running
> Armbian's 7.3.8 kernel. The image combines this framebuffer node
> with native MSM DSI support. Armbian carries a port of Caleb
> Connolly's out-of-tree Samsung AMB655X panel driver from the
> June 2024 OnePlus 8T series on dri-devel [1].
>
> The hung-task stacks suggest a deadlock. While preparing a display
> clock, simpledrm held the clock prepare mutex and waited in runtime
> resume via clk_pm_runtime_get(). At the same time, the MDSS runtime
> suspend worker was waiting for that mutex in clk_unprepare(). On
> some successful boots, msm registered first and simpledrm registered
> later, leaving both DRM cards present after boot.
>
> I rebuilt and flashed an image with the clocks and MDSS_GDSC
> power-domains properties removed from /chosen/framebuffer-0. The
> image booted with the native display driver enabled and exposed one
> DRM card.
>
> The framebuffer's clock list includes the DSI pixel and byte
> clocks. Those references let simpledrm prepare clocks in the same
> display pipeline that msm is trying to runtime-suspend. Could we
> omit the framebuffer's clocks property in this series if scanout
> survives unused-clock cleanup with only the firmware framebuffer?
> If that setup needs the clocks, could the follow-up that enables
> the native DSI panel also drop the framebuffer clock references?
>
> The upstream Elish and Samsung SM8250 device trees omit clocks and
> power-domains from their simple-framebuffer nodes [2][3]. The Sony
> Xperia Edo device tree carries the same clock list and documents why
> it needs it to survive unused-clock cleanup without a panel driver
> [4].
>

Hi Jianfeng,

thanks for looking into this. The framebuffer clocks where something I did =
not
work on myself and I've also been having issues with it. I will drop the cl=
ocks
and power-domains as it seems to work correctly without them.

> The cover letter mentions follow-up series for additional hardware.
> Are there plans to pick up Caleb's AMB655X panel series again and
> enable the Adreno 650 GPU on kebab? Armbian also carries the board
> DT changes to enable the GPU.

Casey's initial driver had a problem with the PPS I think and couldn't rese=
t the
panel. I figured it out and have a working panel driver here [1]. That repo=
 is
also where you find the rest of my hardware enablement for kebab.

- Frieder

[1]: https://gitlab.nura.eco/soc/qualcomm-sm8250/linux/-/commit/672d84fb176=
00e0e8f77769275cb9801e6e70237

>
> Thanks,
> Jianfeng
>
> [1] https://marc.info/?l=3Ddri-devel&m=3D171977260119406&w=3D2
> [2] https://github.com/torvalds/linux/blob/v7.3/arch/arm64/boot/dts/qcom/=
sm8250-xiaomi-elish-common.dtsi#L43-L50
> [3] https://github.com/torvalds/linux/blob/v7.3/arch/arm64/boot/dts/qcom/=
sm8250-samsung-common.dtsi#L15-L22
> [4] https://github.com/torvalds/linux/blob/v7.3/arch/arm64/boot/dts/qcom/=
sm8250-sony-xperia-edo.dtsi#L39-L52


