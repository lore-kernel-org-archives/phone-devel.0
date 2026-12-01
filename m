Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135871;
	b=WDbnZyd8LNZxkWuCJ3HH27jE1gRFrgoZ2Vt0FB9eCz26W+VE9JB2mBw+c/2eOFxAPWNi
	 8jZgg9QblbXiYIWTStj4njEc9EZWK86UpnvBJaCs5NH10kkUveWGq1uetWCifwTqUvwWp
	 z5/nQ9kBATGaHEQbOIb1T/WrN4dss2hqjU9k0XzaiaEyrJzXYkHf9modbPaVXftPq8ycI
	 +QajGD6+eL3vrSJ8PF79O+LNsH7GqvjKglE24A36TsmEC05+WT/81k/9bv38I2V/ZbzF9
	 uDoskU6sN/qjdh3INn1L5XTmD4NkMGN6LyKGc/WgSQsoTmL6ELn/YVGZIgPxfX+ngzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=SPRyGQhJDioqT3fJDNnmiUausCoPUutFhyAp41afscM=;
	b=vlcaZdnaalzZwSL2jLc/oqSWD/wL+rtN9ZlpsRtfqeU5SWT1ru95XipmSG45pv68WHVS
	 BsEjOyD1nZVeS2wsDgUL/+ptdzmxrnT6LfrMdYq/sxAPqqY6I0J6qflYKVEH9TqQmDq2N
	 qx4GbcCdrfK0VzmOHaxzHeCuDTWGvNzt/SGQK/3x435HkXdiMiPegz4tsIQymVwX+CHdZ
	 LUswdUcOuFETlWiLrmK0Bw1HJ8Ox6QJ2FFLSsHNZdZmoY7NKM5Cj47CsJJJm52PWmYy7m
	 AA2IKdJm2gU7jlSxvoR6DOJuMvvAqHS1eQOLBJAa2PugvRveRml5/lwOfQzmvBLsX5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="W9F2fw/Y";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F4E606A329
	for <phone-devel@vger.kernel.org>; Tue,  1 Dec 2026 14:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F4E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=W9F2fw/Y
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d427836e9so1560805066b.1
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 06:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796135869; x=1796740669; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SPRyGQhJDioqT3fJDNnmiUausCoPUutFhyAp41afscM=;
        b=W9F2fw/YUpAytyKCRFChl3JqdfhJHleiGTwIutl+YiDMtgpE3jKUQHR2EkiTkIRJCS
         E7UAkZQ1x8TxNCoJ/1FlaOJgsiFE1RXUne1XYdyf088zgHwZbpL9CAGdxEX5gZuqxcOT
         HIlXq9ILViGig5Eiamqiumt9ftb0+0hKS1qFUYeQiarH9A29/Uh6KCM7fUxLek38I4GD
         vmaD50L2dr+F3q2202XGk2Ro8QM4FYO7/aS4ydwv0dgnDZyI4ZbExvoAyF9oUsDek6jV
         ZRJZUIQO9mnZTpraLsvsCc44X+E07WqOyKTVa6jGOjCucFgiYFp8S6oJtxm/PwMOIFfq
         01JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135869; x=1796740669;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SPRyGQhJDioqT3fJDNnmiUausCoPUutFhyAp41afscM=;
        b=Tu0bv6I0h+Vxqq1HR23GgRDffdG4ni3iJBIApDw2upb0mk5iY5kQ7IaqekkwAqJOIV
         1nLYTTZtO+pWNEVY1MWn6OqVifEy9CKreiO5Ik7yhaQvy8nh9mR6zzl91DCj5FSE44QY
         WCo8y/YSQnfPNqHmrb8sgt3Ee8pWCuNKOXJHndqFuUAtHTj22dKL/sUnNe2yBQq1dgau
         2rL8zWrmiz4zS3asGZv8sMfB5YoadkWAH2gKjZMj+7BH9LbVagsr9ltbtGVSuBEV0XCO
         DjDluOCEMVoUjhqO3KYJ6SbWALDsGl3h/jJ7v4f3QYc0+w7l56LDTqdK5AH8ypEoFu6O
         3aHg==
X-Forwarded-Encrypted: i=1; AL+hErHIMuyDNbpXz8hdGzLw/+6kvean/Jc/Y58Zf1OGBNOmWd2gPcKnclzi+DAQt716ZXlOJjBGo7+vDPfSWw==@vger.kernel.org
X-Gm-Message-State: APuU4Z89n7dsOG3P0ThSw/sb//6+vX3vIy0ElnBTYDvh0BbcS0zm6LgJ
	p8FSLgLFi4ZtJc/weH3Qe52xgKT2vX0tTX+0LzQF2//ONUBnQ4aqntsB1CvZN97U5aM=
X-Gm-Gg: AZFdTZfP89q9JYGdYLeE57ohPpatXslnTmsWHH4BUTglp2js+aquygEE4gQbK2lol0t
	Ot/4HUTTmhka+58sX1areCvda4zVFQ0cZRKfG1N6fCx3rq0/M2xC2SvnbuP/fi3LX35+toSAffT
	Pya6Pdisap93TF67EpJrP7pVJtOtyOQTwz3zqu8rZ7W8u17FsJblkkoEitmApZXf1YRpl77PcJ1
	DhvyzJC0rTntQxOuFzfsbG08QbBK174+pb8vbpBMZ73EVZurzfyAec0dqsVxu8ZmDGWLmcHJ8No
	B+GCjRdXMvJKRP8+I8Ad8A2VX3AsKsm3NgdI0clycA53kt6WaxO0HcDck5wpFeb5cn0Vh63iHiK
	EYO+sVejxy/ZDXeG2mkk0wnB8J+xX/mOVGu36qXsm/4CR4wn34xIb5a232FBZheZF0I+bwt6Vuz
	Xh6sCt1d7n7bCg5HxnLnJAcVvSUdFYWisc8JxmAUUVvUtbxpxsbnMwv3z6xt+S3xUQ/OQDRyGaW
	U1nX1+s5FyVsMWrzchIqq+5NVg7C+uQTWc9Ane86iRqZTSF7Ov6qV5u6LtQU9DOcdUoLOk/67WT
	Uu86bGwmsPRVyvovpNb62jBUAwbmC6qputplIicyRWNLLCE3o4LnqVG4OFFLPJB6NQF8MFmVqQ=
	=
X-Received: by 2002:a17:907:1c81:b0:c3f:7e8:235d with SMTP id a640c23a62f3a-c513a4b0ca4mr2943642166b.5.1796135869139;
        Tue, 01 Dec 2026 06:37:49 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1262657666b.11.2026.12.01.06.37.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:37:48 -0800 (PST)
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
Date: Tue, 01 Dec 2026 15:37:48 +0100
Message-Id: <DN9H0YWRWU0L.2838IJMQAII3J@fairphone.com>
Cc: <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY &
 CSI*PHYTIMER clocks
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Vladimir Zapolskiy" <vladimir.zapolskiy@linaro.org>, "Luca Weiss"
 <luca.weiss@fairphone.com>, "Bjorn Andersson" <andersson@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Abel Vesa"
 <abelvesa@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
 <76e8da6b-5df1-4464-b831-eee5b7e13068@linaro.org>
In-Reply-To: <76e8da6b-5df1-4464-b831-eee5b7e13068@linaro.org>

On Tue Dec 1, 2026 at 3:11 PM CET, Vladimir Zapolskiy wrote:
> Hi Luca.
>
> On 12/1/26 13:09, Luca Weiss wrote:
>> While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
>> "csiphy0_timer", the CSI PHYs 1-5 have those swapped around.
>>=20
>> Fix this situation by swapping the clocks around to match.
>>=20
>> Found by manual code review. Since in the current camss driver both
>> clocks get the same rate set, I don't expect any changes in behavior.
>>=20
>> Fixes: e8560ac937d9 ("arm64: dts: qcom: sm8650: Add CAMSS device tree no=
de")
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>> Not tested on a device.
>> ---
>>   arch/arm64/boot/dts/qcom/sm8650.dtsi | 10 +++++-----
>>   1 file changed, 5 insertions(+), 5 deletions(-)
>>=20
>> diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/=
qcom/sm8650.dtsi
>> index 86fbb0fd6472..bb771c95c3bc 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
>> @@ -5492,16 +5492,16 @@ camss: isp@acb6000 {
>>   				 <&camcc CAM_CC_CSID_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY0_CLK>,
>>   				 <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
>> -				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY1_CLK>,
>> -				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
>> +				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY2_CLK>,
>> -				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
>> +				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY3_CLK>,
>> -				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
>> +				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY4_CLK>,
>> -				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
>> +				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY5_CLK>,
>> +				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
>>   				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
>>   				 <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,
>>=20
>
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
>
> Thank you for finding and fixing it. Fortunately both clocks are
> enabled/disabled together, and the issue has no impact in runtime,
> anyway it has to be fixed, and also the example in the dt binding
> docs: Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml

Sure, I will also update the binding example!

Regards
Luca
