Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916785;
	b=Ft/Y0GSJHUq4D8IzxWTm0I9rm+gIVja/yHdy6/SpAGDsDREQNiK9/zaCAPbP7xl7nJoq
	 NkrMj7UxCu83CrFhHrxo3ubUisd2W3vMZa9RwLizsQ6/MDLrGJ7ubOlhrtiamME21UKxC
	 4hpTRjBz6vs24YSttumN0qqSPT2yy1lSEoaqzq+1IDUJb9PzebSH35w6tHXP17TRRbtzq
	 4/fnIUGvfM+kU7/XTeEYdLS8gANSJ2H7K17RBcd9W1b+gWjzEZVhjDeS7cbkTnvbk6y/j
	 gtV7+CmxN3Fdux5+W4Z5FMelmUDET4sbW8HHFMbGvOWw3rMdqzwOjDMT/SsQOzSWLtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mVztTqNj2S9Ke5+h5Apfo9zMGsVZrC1wF6jfbqWgPHk=;
	b=0ozKgroGCKX38uuGHc5FnCDa5ALL4RulP8pu3eFP22aLOJ9z5ghKIZXJVH2xtUibr2xE
	 EYqn58rnYWsuAytmu/WdgXOkGR0zLOTo/A/6oD0V7CeE+rkHpOWWeBiOFhNSQUsn5fr5Q
	 1oWlxD0GPdKgOnaEMAOOJW/sBQltLigp5ZvkQdBrLDToVS44O+C37kSWgNSLbbfVQJEPw
	 5A3VDcApigxcto8EPyV/5V4J78jD1C3reosUDNnS9rNnvaP045JACzG2XdY51sYMAx8eX
	 p5ia3g2y549yefgD6jiJu7f21+fHVWePIP29yIh0OXmn+rsmxpsziW4LylccN78EsbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YvxRi8xx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kfPbgsVW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C63606A32E
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59C63606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YvxRi8xx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kfPbgsVW
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEvKCm1930537
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:33:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mVztTqNj2S9Ke5+h5Apfo9zMGsVZrC1wF6jfbqWgPHk=; b=YvxRi8xxKJOpLDD6
	NAAwhQXVUQzhmL5xi4i4LXrMYtr+S4fg686BaFwYyZV+3XamjA5/xaftWSjtk2ta
	v/XD8e09+PJLgnqDsHNzyeq6OgMwTtVeXrthbPyeHTN2Cvx4T0qwCX6CmZUPuNsL
	uSoldv0sD7cm3Wspzxum42B682/pGvbzYdq3Ditz858sBf0M4MQ8gmPcI0XwyvAT
	LaWUVsjQg16k3k5OsHsqLOXzW5qPgKqvrpnRJ0sKe/YU3FZY2qQIU1QK7/bFcDMt
	7zOf27DZE53r0n5880V3Vnlulc3mArSdBV7Fj04nQQA8VBwcW341syIiI88VCDSv
	IC3A0w==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfxa385mt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:33:04 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99f15942731so48059241.2
        for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 07:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916784; x=1797521584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mVztTqNj2S9Ke5+h5Apfo9zMGsVZrC1wF6jfbqWgPHk=;
        b=kfPbgsVWVEhnPzQsscQ6/hUD6fQosIEK0hmKh3Nz5/n/NZx4KDXz0noEgNCcajcJh6
         kkfUxL/jTROpKWgPKNCrj8eRmgeHp0CMc1VhEjQFG7HDnAbp5U40i7Kws6hdqLbWDtfI
         +fi/SMxsY18Bzvkgg1sTeGFfayZhWjlUUbjQzc00OsSnwX3lVnmjvVyVnKWQ53u5Bpfg
         iGmW3TylhRXCfbqOuAxXwmiHfDLESbW/dMSJ/SY6Q1iyaUK9W+ZEafH+5ZSDdz+5ucGD
         awqwFakCbKildscV/AduG71VlzhLdUYigtoTCJ9OimZIcayNDn/i/kJ4/o/NOT4VhOUb
         sSxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916784; x=1797521584;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mVztTqNj2S9Ke5+h5Apfo9zMGsVZrC1wF6jfbqWgPHk=;
        b=yY6zKJCmxe7YFxIIS+V8P/ppUgweX8h4NB1EKd5UUgy+231eV6sQSCa1c0u8t2XPW7
         Ord+e+JKiDdjwQDYS2GNXFOBRIAF+omP4LO4OOiEChyV8t5uq61ZSHkmqVOFE5rSCAeB
         fBCkyEeXiTDjaYYB08aLtLc8EP5b/fciAC4nt6fI4pLolP+2ug2YnKFj85FUigr/2YoZ
         GmVgvBKuz8z4pV+hrmEsDDLzvviv5Epr966HNuuv2saxyBaXnrkVUGEinMR+zsOYbP+8
         sYobJfdQNo5K9lAaoL577B7GPkfcFmZVbMF4Ewy8BDdykp6CE/JNYdLOtWmOtEk5jpIE
         5sHQ==
X-Forwarded-Encrypted: i=1; AL+hErHfwkqb3Wx8FGf3SXSDjw9JDOklgWeaU1Fgh5MzE9scIMS0VXKND4j/WOWxf4PWfMIqSoRkSMf6Y3k7vg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHa7ebSZou6g2UVQDIMJcYxznvljRhkBYHsMHLlnP6P15le8hII
	ycwoJ1OAXcUOnCetOZ1qkaFwoYk2xusSEiM2epu4DkYx9BMmYWcpAPMcoUZ21mVkrpG2u5RhMdJ
	CraRSddzEOvia7m8hwhvgHACxF42T+GKCfY624wedw3YYA+y5hx8IC1zwZauQaTk9vg==
X-Gm-Gg: AZFdTZefqspW/hy0UV+kAQFArr7TYoHk2ofD8BEix8IClSmKRfGy7vIMV/hd2ns5OeG
	EsV4J5UZAWsSoVgXEXICujDUk+4iqngaaCPOJDFAd2Y8cMddSW1ytAh1pB3px08ZPFpldEhxWvt
	tq9C1AwvdpjaamvMPgi6Z0J6ounHGY17AU+V17+YC8/q/m5YbgXVuXWbQAugJSHmlVNOZks2StY
	3ucTZq/RGnG2SicxSOZKSBhFVnSl7bFTnaUOsv6n0IfBWpmkSEaBrOPsNNx1QbKCxED4IEsBAei
	qqelbIsRZNqyQf8YwVZmnuWXydvyzG7lxz97x/RozhyJ0SgJpFpJwZnW6tTYmwwKwNKXoOrBIKM
	lUUY2jamJUmJ83kl+Z3Dz8OjFw2GQEC96eTdQPucN6EjlttMiTTw/eG+preZrBmJqP51uXRc=
X-Received: by 2002:a05:6122:2bd9:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0566bf7fcmr3252790e0c.5.1796916783650;
        Thu, 10 Dec 2026 07:33:03 -0800 (PST)
X-Received: by 2002:a05:6122:2bd9:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0566bf7fcmr3252722e0c.5.1796916783053;
        Thu, 10 Dec 2026 07:33:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8153sm200942766b.35.2026.12.10.07.33.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:33:02 -0800 (PST)
Message-ID: <d5b71208-4636-4d10-9c43-8876d1bc183d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:32:59 +0100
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
Subject: Re: [PATCH v3 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX7yHXM6qSKod8
 PHJFtRHcrHL2cVi7fv7H1ROMOhnKhdlM9HU3DaQmicmRgaII66n6OfE9cDZkwFfXpnYKgs1YPW8
 qPNQsf8GXqCz0wcs7pf5vGoQJkDFLId8jjy2nqCW+0lB6gG3DZidTTyKySjJk+u71CxBkY/nvoF
 x0OtOXe82UB54eQmXv+M2RTL5Jhx9w9koOfMi6k+7LIaIGcy8BKprmbhd4rB/0eWzTDY+LmCOvh
 0qSqUOZom+/ryLe38nJp5zHRLy0OAnSaslAwN9PoEb/kYwndVtAvsjDJ2wPwyIwnZm3TeeFrmV9
 k7mzzgS+IcB97+6u3ApqVPHcGPzT6ZYuSpkd5/Sy8/ho4YMEitPU+QUxkpalxre3IHD715nMQrZ
 4ClOD9rosuFfLySzDD0pWuZuFawEbsgBkrLKOQklwhVMng9BSOYpMWHt4vg7QLuJIJtXyn80iLt
 Lv+0d5Z6yH4/g/zKJqQ==
X-Proofpoint-ORIG-GUID: -ESM56jNRJaEehxpULe2TjkNPNJbqogk
X-Proofpoint-GUID: -ESM56jNRJaEehxpULe2TjkNPNJbqogk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX2uAwyfOohY8Y
 M+16spMtjtROS1d6H7jdmo5462bZQbxVZ6uXLHuZHV9L4qzfyExknGdK5LBoJzno4R514E9zAmQ
 CD31I6jlpEX4/XopVtQOfrZGu9Z5ShM=
X-Authority-Analysis: v=2.4 cv=XZUcX455 c=1 sm=1 tr=0 ts=6b1ac630 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=tD3WB8m0ovaZYqkO0MgA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
> for Samsung Galaxy A52 and A72, and list firmwares needed for them.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

[...]

> --- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> @@ -13,6 +13,7 @@
>  #include "pm6150.dtsi"
>  #include "pm6150l.dtsi"
>  
> +/delete-node/ &cdsp_mem;

That doesn't look right given you're enabling it..

>  /delete-node/ &rmtfs_mem;
>  /delete-node/ &ipa_fw_mem;
>  /delete-node/ &tz_mem;
> @@ -585,6 +586,10 @@ &qfprom {
>  	vcc-supply = <&vreg_l11a_1p8>;
>  };
>  
> +&remoteproc_adsp {
> +	memory-region = <&adsp_mem>;
> +};
> +
>  &sdhc_2 {
>  	vmmc-supply = <&vreg_l9c_2p95>;
>  	vqmmc-supply = <&vreg_l6c_3p0>;
> diff --git a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
> index b9cff60efe6f..8703dcd0021a 100644
> --- a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
> @@ -13,6 +13,7 @@
>  #include "pm6150.dtsi"
>  #include "pm6150l.dtsi"
>  
> +/delete-node/ &cdsp_mem;

And don't worry about this, presumably this device will have CDSP
enabled soon too

Konrad
