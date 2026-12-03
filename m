Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305888;
	b=z91OoplExvJFDiR5/sl3Rx+p3NenLb9YSi2w+1Rz7izyilaYy/gFIk7EtbwZBMmcIBNy
	 +ca+tCBvS2UK+ZNIrcjXbbd1uzF2i7MkhMmYvIPOqP0R6xrF5ZSDDexhnw6giBFW5pCva
	 EOMu6kPeaA2HZSrkPwFBJV7THBTuGAunifacFyUusDOMQube0gkTLmqzv+fGYMDP8WLwK
	 chlI7BNi0r1Owdx7HGapy1pRy5UMtAQEso/bNFmN5GBCOlrZ0qrQwQaOWiuBBPPZqmKeJ
	 FphAxFDI9SP9nHrScYntjWBnU/+wx2nysB9QmHo35XM8MZq0udJ67+MygPZ6YdWJwwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8K7AvuqcCxkCeDXPb8MGZR4zWu5W6zE4eb1oFF83oZU=;
	b=5fXZbeSsUFNl+6sBuW9wJyFSV8Z7AG92IWoH7Iju+5qTeDRyueW7DpsLCqbsRI0P8CND
	 4jWwa7pi8wDWW/zzFCBk3Gq4EimViuA4FHio0W1RBG72OWnTeho17xi2mNEUXoEE9q7YG
	 IP4KWXp3v+ZncHrJYvCH7eGBBB4zm+l0DZeYuxsZioKzCTyhhdkIU5SR6VpLBjCEZYnNu
	 BkKKTbihbRx69amGgwYBKaUI2fh+MsS3hpz2OrBJj867YfGuz1zjjWmq7lJk9BDRP1iTN
	 SCeMWmhnnVKsFwO224ZLTEjSs3Qxe2g0TDra6mMFkI+V/AcH7zUtBSSb2CF+p8JUHbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TObB53hF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K22jfGtl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0706606A330
	for <phone-devel@vger.kernel.org>; Thu,  3 Dec 2026 13:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0706606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TObB53hF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K22jfGtl
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmC3f829102
	for <phone-devel@vger.kernel.org>; Thu, 3 Dec 2026 13:51:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8K7AvuqcCxkCeDXPb8MGZR4zWu5W6zE4eb1oFF83oZU=; b=TObB53hFgU7g79x5
	d50n0+tYMVEaJhpST24cgPXFebkjgb1VLFk4Ncz+s6ufWIxALao0txhJRUhqhF7T
	d4tB/rkbl4O7lA8BJS3NK4c5oyZsASrUiAqPLVGy89Vx+9Gb2z7zO/KGFJWVeiDX
	AUxTQO/szwHQn1yw5ze8mYXWH98KSUIs38m3UsKfjqhOpf6pS3IJhLBARxzRHq+m
	VkhkUYujJlLUYc70nALd63ujjEJxl2JDI5hnVT8FNXc4Ztc47aN/nE+KR1CHFgfT
	BdYDRalTVzpxxckBHvUaCJSutxOGcbXhHHkaX6uADRCa8crfl4Kc6jZhkBNS2WHL
	XJJJZg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhxp0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 13:51:26 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-77f133855b9so563195137.1
        for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 05:51:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305886; x=1796910686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8K7AvuqcCxkCeDXPb8MGZR4zWu5W6zE4eb1oFF83oZU=;
        b=K22jfGtlbTRwaY5wtb2UP9SlYB50au7vSbJeO5mVcbXtZMT516wc++u51ma1v4YrNn
         OzsrKNIBeYwWlqChdwGzCsucdSSiGaQByjqUy6i5hubLzVhmtggowSSmNZbfOH4YLImh
         NmpSJDAoLmw1Dk0MOHi1Mbo9kJ3gOu3xqAnY5ddrlUGazQrpZfMRBinA/n9UziGbqf68
         UCxFD6vs0ddh14ekd3HLhH65q79ig2NpPPJapUpHd6+JBikvSZ9MgZG0pTgWUa8ivbDU
         FTeO8/xWWPmmyt4Q/PoaXybeppIyX/5mIjhCsZP/HjRkXLfslpDZFO9t0S7Ny+ZzUgtq
         n9YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305886; x=1796910686;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8K7AvuqcCxkCeDXPb8MGZR4zWu5W6zE4eb1oFF83oZU=;
        b=U4KJvNV7eGShB0b+X+VAEP/Q/dRaRi9tYuULsiv6YBq9kE4v6o5VZ6M2UGKNehaXMN
         p86KgWZM2MRogJXUF6UznsHo4CmphOlygSSeMUpvSrPGX8us4XXH3k9vEpbjCV2bnxDO
         pg4RumT7VjctlO9xtf5E7dJYGB2ThRdsqZeYhKMXfH2E1Jvm4Bn/fSSBg6l+4YzMQ6dL
         QqDJI8cC8h8CBb8/uQkNZoUqQh3Mr5L21Ln1PQJ9paCxQYs4U92hrA88bmXs36s1c3Px
         HRUmHz0Z4MJDg3nyNh4iDJPaXk/uxcbjKUAB3DLLO8fnYdQPsl+UTqz0/9tnEZvZuUJ9
         eQxA==
X-Forwarded-Encrypted: i=1; AL+hErE1wxKQHNrL85xTSY5qDZ3yJr5zfQRs3TW/q/nq0CY3IsYjcZ2BAjgpw3QWESO2EPDIhhV4IS7Xf6kjXQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Qwt6QqjIOHAzJAVs4RdnpSMwxuae2sXeU/Wx3O8zSA9GoUlDz
	NVS8iNU9eoO1Tq+2CeWWRGbq72BbclnP+GrdrYLaPf+q94Odwi+W7TVTMamd9oSgYIDDi+z1/gz
	cLq57lpTgwwVL+scASo0vJZiwfd+7fQWZzED1AuigHXJgoFk8H+W7uCTnGLErd6HeGA==
X-Gm-Gg: AZFdTZd/W4REPQrKVPDSrD7rCUOlQ/rWVND4ab3Lr0sNj6dhHB9NhwWhBohjs/+s2si
	e4IrUKqb0iDWN9F65212/aE8ykhA2Dq5qM4XS/Nty02Z33hfQXJkuNJifq4Qi8LqiU0m5dcxoCk
	/FRtRGUlYAjr6dHVVx1Fv32TVFQxHURZoOOCIRxp9COIfiD49vmDj27gHu//5kCp9i2dPfCjtPr
	LeTfA6a8qe6AbGl44zoqRkCmX+Dw83Bv4SimzWqKOvSwcVI4BbzgLmhqjN/0mVoYN0sYSfjitgo
	s4CVAdrgbazTk0jTnUS8wI+zirHNnJVEYwEuk8j2qlT+u7xBnyXzm48eqTph67OECYyvVFTVGlo
	kMXWIVGANGzOJdrdwMsThca5IfY5PwkI97eXBehfjw1ghG7KWWd4zzUC0289vYwf9sIttgw==
X-Received: by 2002:a05:6102:30d3:10b0:7cc:174b:f7ca with SMTP id ada2fe7eead31-7dad8af9edcmr1006902137.0.1796305885496;
        Thu, 03 Dec 2026 05:51:25 -0800 (PST)
X-Received: by 2002:a05:6102:30d3:10b0:7cc:174b:f7ca with SMTP id ada2fe7eead31-7dad8af9edcmr1006861137.0.1796305884934;
        Thu, 03 Dec 2026 05:51:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35641sm17415239a12.1.2026.12.03.05.51.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:51:24 -0800 (PST)
Message-ID: <0ba83394-30f2-4b1c-b13c-725b7ff3a4ac@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:51:20 +0100
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/6] arm64: dts: qcom: Add sm6115-motorola-common
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Michael McAllister <me@michaelmcallister.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht,
        linux-kernel@vger.kernel.org
References: <20261109221453.658316-1-val@packett.cool>
 <20261109221453.658316-5-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261109221453.658316-5-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX3RvgPH8ROmGn
 m22Kg/lO7/ziRPeNNuVvm2OTTSqF5aRhIxvBuCauJcfOlW32+sqoDG2wl6SzfUz6sAZnMfXi/ca
 xlxZWBzPwoFJeimxtI7twregQUHfrYMTHEKqZrdoVLrdidRwFBvTAkPFX/0xx1BU5S5jnb/TNgZ
 lL59kNHfndEMrf+wF9OKV/qHTFspmxfG9xOhtx1V3MoZ6hGlvNeNWxLPL5SdUOXRIHhmfJ5wCkT
 6fsNzURu9DjR5xhU7Ul3YbXMTqBuZRDjJWvIAviSvis/+7as4JZ05fJhzw4cawQlnYTAnzGuQrV
 VXDyvgqE74G3u9xVSG2p2DgrTSN+ZuHdrQWxlDI3BNldz/Ba/JQi3qrj3/Rsn5KG0gJbgTXdGKT
 dZb8yZ87cAcTI2Sr3Ja0XKI9OCfwFUH2FDHg3Zh/bTRaJU1isNlQPdoGHIEfA7d30BjKvvVcV+p
 OEH7tJTIb276uxsJCcg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX6HT1qXTTFrMl
 CuGG2ccTzEsF/VQfngvXn5b2eu/BGuKDXMWsAWzh81XYkz1Tt3hPacLDdF0GI9z65YCgOo4XbZF
 Auq+8ayED4KGHju01AZpaUzlefiSCs0=
X-Proofpoint-GUID: eTTjcg1zZwJY8rfAOMZ90198rFxUV2he
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b1173df cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=_tmC5YKXEwceYwCrx_gA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: eTTjcg1zZwJY8rfAOMZ90198rFxUV2he
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030054

On 11/9/26 11:14 PM, Val Packett wrote:
> Add the shared dtsi for sm6115/sm4250-based Motorola smartphones,
> with support for:
> 
> * Simple framebuffer from bootloader
> * Power, volume, and assistant buttons (PMI632)
> * Charging LED, haptics/vibrator (PMI632)
> * USB Type-C with dual-role USB 2.0 (PMI632)
> * eMMC onboard storage and microSD card slot
> * Wi-Fi, Bluetooth (WCN3990)
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---

[...]

> +	chosen {
> +		#address-cells = <2>;
> +		#size-cells = <2>;
> +		ranges;
> +
> +		framebuffer0: framebuffer@5c000000 {
> +			compatible = "simple-framebuffer";
> +			memory-region = <&cont_splash_memory>;
> +			width = <720>;
> +			height = <1600>;
> +			stride = <(720 * 4)>;
> +			format = "a8r8g8b8";
> +
> +			clocks = <&gcc GCC_DISP_AHB_CLK>,
> +				 <&gcc GCC_DISP_HF_AXI_CLK>;
> +			vddio-supply = <&vreg_l9a>;

Please build-test the patches!

[...]

> +&pmi632_vbus {
> +	regulator-min-microamp = <500000>;
> +	regulator-max-microamp = <1000000>;
> +	status = "okay";

Let's keep a \n before status, uniformly

[...]

> +&sdc2_state_off {
> +	cd-pins {
> +		pins = "gpio88";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +};
> +
> +&sdc2_state_on {
> +	cd-pins {
> +		pins = "gpio88";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		/* This is odd, but it only works with pull *up* and ACTIVE_HIGH */
> +		bias-pull-up;

Have you tried pull-down?

[...]

> +&uart3 {
> +	status = "okay";
> +
> +	interrupts-extended = <&intc GIC_SPI 330 IRQ_TYPE_LEVEL_HIGH>,
> +				<&tlmm 11 IRQ_TYPE_EDGE_FALLING>;

Please align the '<'s

[...]

> +&usb {
> +	status = "okay";

status last, please

Konrad
