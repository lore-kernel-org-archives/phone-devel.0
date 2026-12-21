Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856168;
	b=QxA2OKuy3k2teOZepdY4sgq2idC443W1nR/HlHOV0d/0JPMEr28xeiUzDB8BYNm8XlcB
	 NGjFg5eIVvOTL7pW1PEr5gxGdf5ZF9GP2avKK0yYvuOZaCxBIgCEDCNVDnhsnTJIdiwuC
	 gSYPVjQnNbfNuyIuykBci9rGUJoKEV49MrviMT1rjgt8H81pu8yjGSwyPR/2TuIJb0SuE
	 OHiFzArVsgpFsK6BY8LfBWYGF4Hwg7ARfgS8wfK+dxH1ahspC5Ts3R7eRkmWWmUzpuC3Y
	 j2TgPblZJx0Avtzg3kfXgGrpQGhTgkuLP/giG4MH0XytYGc7XhXU4//6dnMSmv0nptw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=;
	b=fj/X5lCQaXgPs9+ejdCByh3qMo1Ke9rvq7BxmQsWmQgNMpNPv1mVnSr1z8fsZ00or7ad
	 LU+z7oMMGf5KWpaCYsIC2ZzRZ2nU/zGVl8ylhjGK6nCudvAdVq6M6C88KfHnQ644+a7mF
	 wLSTM4E3wOFohF5ZJ3REdLVsNw7i7oO+lnXmkFtw29xu0f+d1Wc+O1jG3pC+BK2lXM1MH
	 x/67xMIo1QaMWMTyXJUJAj5zSIWwU7E5Hxs32WpBY1HMPUJmLlHm/HUJE5comGKlFgoi5
	 4ObbkT1N0k8KpnkxpozTi33CSJtedBgMc0B3wZSvFUnFuRa7MNr5s8pXyOsmMuY9N3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ncr31r5a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BgiXVKTs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4DD2606A31A
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 12:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4DD2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ncr31r5a;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BgiXVKTs
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUsHe095511
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 12:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=; b=ncr31r5aHr9GJDcd
	tePof219fmyyKfZl+S2IoeppNDYszEvFmr4sR+DQUl23D6DQ8LWSBzsCpdiedkqs
	r+421mRypjUmMAASU6OEvGJq5ZQ73y0lVisB6i/Ji1fA4uSVyGZGPF+KP/LEwi9u
	w5ojYXV6klFmPojfddxkkhUgkuWkhm/1u+6yFNcgzHrdXnqV414mnbLwZyUTp7jI
	onS51LWkDIvQzMwQDJB6uehvoTSaw4HFBP4f2croOAP14JJV7BAr2eLaZhPieqAC
	H0nwlScRB3oSz0zCLyT5rkMMeEAE2XSp6raQcA4v262RIyieP9igtqBg5BzSWubc
	sZoZAA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ah6ht-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 12:29:26 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc2c798d76so129965137.0
        for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 04:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856166; x=1798460966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=;
        b=BgiXVKTsEt/6QCxo2mgLFVgjhsEDpu1K713RZsSpr3s2/DhhRw8zITjA/JUTWPuEYg
         Hqz8GR/NwhfnrG57IwsrHS+wxZ5VUyaQIHc+V6dCn0iFbAegEFPSSlBMSBCx8itADrIG
         RSY9xW7yN8GJFt41CBxunPLxxM2Muwk+RAJ4lwOmbndDDzs3motWMRRJoYtN9rYxK9Jh
         /rX1BqbC/99lRlBC3p5SueJmePa+SeeSPVG6IZ05rwKGIEV/K0zqA1n5z3S2UwYiU5t0
         2oJI5m67J+VERP31iv8sWn8vqzV+3kY7zTAK1I/RfiboW7z33BmQ8/F/Csjop4ZyaEka
         9Keg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856166; x=1798460966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=;
        b=R47lMNIpv/rQ6o4F+2G/M+03GBFYNIRPzripZC+4vzNkbRYjdoTqE/fR9dTF27VHxA
         4LxmD0rdcvF5ZZjMD+kjrTIYlPwWXe+U/oI5IdDsX5y8IMplIgL8sBKzGlEe1U9lZmY7
         CVWwAjrJxxVSUmet1G40So3DsWWnq9Oi51lxuAvWw7iWBBltEc8PRmZCV4n0grhtT8iZ
         8glDpjKVdgQrD0SpBlEx/SpD6r/zpXNhyTt5HkovzsOUba3CqdIj4WDD+i8uOpcsyXrg
         3o4uIEaq/LfJ8/P+DHtzF+qBpJo6ixew17sYsaiBrZ4euGdCUURGdjycIozOSWQRQ38E
         9Wug==
X-Forwarded-Encrypted: i=1; AL+hErHiB7mEb0eHG/ugJUIRTo0vgVwfROuC0pLj43792T9X5ZGvDgWgGz8r/YzP/OCqZ3kQ2WEUBc3n97o81w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHsA4ABfmhiAIWFpYMF2Lip750hI4F8tOjqWVLdqt6o12Wzsdbn
	FUFpAAOQ6tuvzx3896m89nvpa4M4GsTSYg3OzxaWoUDoj4a+6a2IT4aJ02m3qUrB2eU7qzXR23s
	Tehn02j4yjZLA+iF5GWf5gQhIekBFPOBwD/hZLDaoHakDGPhhmBZjfjnDXreZbph3OA==
X-Gm-Gg: AZFdTZeFVlAjb4kUUqo5rukWl6z60RJ76WYWyZPlxR+QMdfXxUaTOzNHfNqjBDY3pJn
	FokyTRPwm4s5adW1e0fiO88IgLhjnmPK3SnQZywMDgupJMugWdvYmv4PlnhRZgRhDIf5KuL0BJ3
	gZDYZtvEdqwhlWcfwzUfi5VQRS//j/ztJfRqgKOdeRMchqBoBrL5jqxD8/rdhuPn2XioAIufAXU
	jBcFGXx/jaYEf2X9a/TmoEYvJdfCuG2Qz4tQVSP24vUyCy8HZ4trL6iogsKwHf9i1aj3r9fp8C6
	KbWP3GbD1NiingiguiJ1zJJeDiMoLZBWYYTUN1Fw+NFPWu0fJk4Ga6iGyCEPw7ewV1gmipzCF84
	vQkrHURCK9RRf1bgmud5WnhVPJNRtMtuivTRtoDi8ef/ldX3LOu+TbgkrKC1cXn2gvwikm2RRac
	s5lbJhRQ==
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd9019a3eemr1880571137.0.1797856166152;
        Mon, 21 Dec 2026 04:29:26 -0800 (PST)
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd9019a3eemr1880558137.0.1797856165741;
        Mon, 21 Dec 2026 04:29:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca76bsm166756366b.19.2026.12.21.04.29.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:29:24 -0800 (PST)
Message-ID: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:29:21 +0100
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
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
To: Luca Weiss <luca.weiss@fairphone.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX+FLJohOnDKbY
 GIaymFkb/0j9epLbvjI5pOXsXl7lCy0C5XMcN5xtSd7Hziez4wm4W/0T/frspKlP+Nz1JobY+bB
 nYwsU32yNCMxBPsEjnJ4NgcycK4GBoQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXzbcHJ27ISmEq
 M95Ugwfdejgfp9LK4CaAmReceQsUXxwsQSbAkCZqpugOIfshrhKMSXhPFnq7JRVRZ+hlEYTFHCN
 7XaqDC+YFFXqPzpnbRgYJximlbGV0/6DRhODAJ3i+VFC7yMMgSsF2pg4N99FVRnKu0jj8njy5n+
 rMKZGl6zWgHdF0RtwKaV9mtRuxgwkCSi9FHQIQcWKMkdkaul6ORY8WBQrMSq7YYVvpRQSqvOb8t
 XxMjnAyKga1jtH6zFv9U6wrXsu3re4S/6C7/CFcP+6mPerWr9uS2foe7lCVuxoILvL0PIKA1mhI
 r08rMbuVWM5JjQw0SVbdJG3jlxypZGArHiOernMgJzgGkiWM6XgJyb+AAhsEYQsd1Sl56X2UDXw
 nXhzZ1TpTgdilC2e99TnpYNhHyy0ltzXuupk1tfpxR9P2xI8iBgs24ddwQt5OX9F5PSZoS7fhL/
 4fiYp9lnkvtTTA6+tbQ==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b291ba6 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=6H0WHjuAAAAA:8 a=PxcQtNsWjO9aFy6V7pUA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: Uuof4m1WDfdvynv9gxCPBRqCihuQkBvJ
X-Proofpoint-ORIG-GUID: Uuof4m1WDfdvynv9gxCPBRqCihuQkBvJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/18/26 5:39 PM, Luca Weiss wrote:
> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
> function 2).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> index 565752af2204..b846af3f5ec3 100644
> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>  			status = "disabled";
>  		};
>  
> +		pmk8350_clkdiv1: clock-controller@5e00 {
> +			compatible = "qcom,spmi-clkdiv";
> +			reg = <0x5e00>;
> +			#clock-cells = <1>;
> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
> +			clock-names = "xo";

I think we can skip the -names here in bindings

> +			qcom,num-clkdivs = <1>;

This should be a hardware fact (# of instances of this block)

Konrad
