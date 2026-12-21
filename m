Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858237;
	b=lB9muVZi9wloBbHDt0Qo6xexBQeLZGwsHL5nohbNkFJtkjmJ8BUmGVL0hCW5ararV5qb
	 0EKNVAtAnQmNPUDAiAUe4W6ar+1Rtc8MA3A9aExU6MDratQk6WvitdaCn1BODNVb+0bOT
	 mplVP5SpX4193hfLqg731BVDN/6cdjTM7P2Gr3kKgk4dc69GXVOmMx8hLoAkzKfZBodmB
	 RqYYit0c3aFqe3gqPOmlKwZhsGsksL9QvJ7hWHzwmhQZA4QeTa2s5gKptps0im7Yqw1Rn
	 GDNp5liU/GX5RRFi34944umOOHn0cVcwfYhswDMlMgEbJJ2DSELBGaItpiFFXCO2rTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=9msFC5N+5rKKo73XBrG3mMr+sGRnSTdTAXCJ5WTY3so=;
	b=ysrMml3ucCBdmCXes+C6hlwFdABcUPyGgOSSqdZGD7R4dBSyYlKtaVpznrIAtnYYwaGm
	 +u4goDSxPiXJpGClTtILdd0ZR4l+7A71kHxeiXsYY6nSEo9/JHoy4LV+rg0TquLQG+EP9
	 1JFEuII5wNbLyVD1MaBgp8LlvDolIFjhPCM1OE1xYKBn8LyIH/XMkycElFH2txbiDVb6G
	 VrHj3F1hqOn3BYgBiW18cio4ePAjtPzdrj7fuQSudOB+w/kr2Typ09jBPkCm+eTgcCJYe
	 lgFXKrgwCvPCpSeUSiTDCRuweikLDOpApJiArbqjQTtCwqXqY4EokDp+dlCsuGDG+CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=BRvaeZMh;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A99606A334
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 13:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A99606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=BRvaeZMh
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c530a7692bcso594889766b.2
        for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 05:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797858234; x=1798463034; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9msFC5N+5rKKo73XBrG3mMr+sGRnSTdTAXCJ5WTY3so=;
        b=BRvaeZMhotjN6MK5nvK+iKPaXlEOjs/oEMQQwlll+d6y3CCDCCT+s0Ydlyz8XLs3Ni
         /uKyXOa5bOcGaChYofcNjOMwwahb8dQ76WtST8HfaWBFUW1PYibTsRmzfLwFc3sVC86e
         3ETq5VQfV1brHg6tq338xo9ZMqpzlHHt9JQ+B32KBmHQ3EZwKYXfRm++tRPTI51T9/PB
         pAGJotejPJkEqZ6HnjidFnBHNyGcanzngrHKt5OjKIgrcsdrTbUWM6EHSOr68UVBDWRP
         4jpXW4BjmMVWgkzqxhXEgT0OK6j/cuAXF1T9SVnwiVgBRCUvVDww73fv1yP1F+n1AjR7
         Epcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858234; x=1798463034;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9msFC5N+5rKKo73XBrG3mMr+sGRnSTdTAXCJ5WTY3so=;
        b=VsX5q+4gYCDBnnXKmOG28WJVAW4Y2qajmH/nt8iOw/8YI+2g+hj4xP62qgbM9+yEc3
         hi23Ztno/YJG58k4plNRnXyXOb4dLv001YpmbWkBe931JiX3BrScQvql/vEEMgef3nW1
         Pv4zZr0J4Rx54sJzi4vCH+5X2bLLj+9Bzkn+LM7EMRIb72ZSHp6H+UNsC3pYI03HuXsy
         Di+egFx+SgoZWXkHxKZXeJc6qVWsZfD5VJa4DCFvLtvv6YGBbuNKAGPKvh1iqiGVsfFK
         M1h1QTGyihYltNguCFp2yR5y4ufwZYci501qdyRGYDEUFMFhgAaG8aTk0hMbgEFiebHB
         oU7g==
X-Forwarded-Encrypted: i=1; AL+hErGgL4QwZCbGIjfDSVJQ+HuIpN2H5/J4YA6GnhrbQ129xPyHya6on1R54RoukTbsE3oezWdH0ZtxDLP6aQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtaH0E6+RqEa9aF3EvU4v0THzoCyzY3xcjZnWTbv5DMsqzcMQ7
	XaiJvb7Nm9lotqWsrLA9RgIeYcg+geeKrz9Q5LXvl9BRl1gz7LA4Ycd04MnKFnPnkJI=
X-Gm-Gg: AZFdTZcqRxKIM/QtJ2Q+P53al8R/RKA4L4sHLrOMqLN84gZRMwqx0qakF2xZtpMKnn3
	33uD069sBMeBEeyexbcAx3NG9JvUEpBBwuayBqpnktcNI6QcIGSAD8IsEFxVSM4/jgSZWBuKyhp
	/kaqGd+4sHkh5DG9Ok78+5E8FSbXeQUmUpSo44mHkLy9Ww4ihsCmKxn1Os3MqaAIwzFpRxEKWrZ
	4xnX8cWUc7Ol2xAXW8SW7Q8xLjf3HaoaNcF60A2X5fWYFg8GrSI6JHFXF1Z19d6oeBxxtKrrFZk
	VJAaYw/ORztYXpn/c/5gYlJ1cEGQAzh1NDabTuZJGtYIripq3faS0F/5DUF3qrDCbvggUhnFFO9
	6Coqs8gz2Ezv3kvpFf9ltneV9PojOJ8tMo4orM3qAWk2H9c1D68ivcXA20rLT+21BHxLtmS62Ha
	KC/GWn+mCveGVDU5cS5Ew5U6YWMgWL2fXJetp2c4zyqyXv9Vs8XBk/fr56ppEzFa1dt/BcWSztV
	nlUlAMShpMicdRn+8gUjsIIxNBS7f7OTDqnXfDuyHEFS5Etty2Z1VYTm+JpaZVN7RXcQY2UkEeg
	cNMV4AVDWANNs29Gbxunl96GWiRrtwPuawABjRTMoskLtosGq50CpN3w886ba2LTwXl68vzLgWy
	7+lX1yvwmhRqNaT7Qa2qV
X-Received: by 2002:a17:906:4fc8:b0:c52:750d:881c with SMTP id a640c23a62f3a-c599c71927bmr403249866b.42.1797858234032;
        Mon, 21 Dec 2026 05:03:54 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3368sm170817966b.38.2026.12.21.05.03.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:03:53 -0800 (PST)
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
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 14:03:53 +0100
Message-Id: <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Cc: <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Dmitry Baryshkov"
 <lumag@kernel.org>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>, "Robert
 Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
 <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
 <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
In-Reply-To: <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>

On Mon Dec 21, 2026 at 1:35 PM CET, Konrad Dybcio wrote:
> On 12/21/26 1:32 PM, Luca Weiss wrote:
>> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
>>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (specia=
l
>>>> function 2).
>>>>
>>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>>> ---
>>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>>  1 file changed, 10 insertions(+)
>>>>
>>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/d=
ts/qcom/pmk8350.dtsi
>>>> index 565752af2204..b846af3f5ec3 100644
>>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>>  			status =3D "disabled";
>>>>  		};
>>>> =20
>>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>>> +			compatible =3D "qcom,spmi-clkdiv";
>>>> +			reg =3D <0x5e00>;
>>>> +			#clock-cells =3D <1>;
>>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>>> +			clock-names =3D "xo";
>>>
>>> I think we can skip the -names here in bindings
>>>
>>>> +			qcom,num-clkdivs =3D <1>;
>>>
>>> This should be a hardware fact (# of instances of this block)
>>=20
>> Are you suggesting to update the bindings and driver? Both are a
>> requirement by bindings+driver currently.
>
> We can surely drop the -names requirement (as it doesn't impact
> anyone) and use index-based lookup (since there's only one input
> clk that's trivial)
>
> For the other property, it seems like there are no in-tree users
> of this anyway, so perhaps we should just add another compatible
> (pmk8350-spmi-clkdiv or what have you) and not require it there.

Looking at the .FLAT file for pm8150 (which has DIV_CLK1 0x5b00 and
DIV_CLK2 0x5c00), I think it would even be reasonable to have two
devicetree nodes for it, as it's probably just hardware copy-paste. And
I'm guessing they're just completely indepent clocks with no need to
manage two clocks from within the same driver.

Or otherwise have it like the PMIC GPIO driver, a one-line compatible
entry that defines the number of GPIOs on a given PMIC. We could have
the same here.

Most PMICs seem to have DIV_CLK1 only also.

Regards
Luca

>
> We can then probably drop the generic compatible given it was
> never exercised.. Krzysztof?
>
> Konrad


