Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036525;
	b=ntUfGaewUqfXbmc0Jh6F3ohcxN43BZngmmrp+vScyRXebYafFMwNbwyEi1NuUxLYzgAY
	 piMQJF0swbXzj/DJC7oR1WPN1VxDRxnibbzzY6QqkCh04N8MHof1ctoU4MkriGzm5A/oJ
	 8XWpoz/N7RsHuYbQzDofRjoEQ/+c2NLxA6h1kGkb1hxcM2vG+0PlCxRvJTqm96gEGjWc6
	 GsVJ93cXlvNIje3nTLMRyriv7qQdeg8IEmVs4utbQYjc2u/zHihlNlGcwZ9XXb42mtX1x
	 vE9ntNYrXSGneNvLF/p4nrMG68T/ANPz/h2SMbc7m6nXuaR1KgN31tD0l3J/jRg83Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036525;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c9Vm+3dETa8ZAAUe+w01iyPyeiTpFPL3AT6fQhk0QNQ=;
	b=FunCKpZcIAE4DiiBxtXRUWnDPX5HNuTXu8aWfxlRBKkqGUDSJrLxmymHzr64VAw8tDcN
	 dVdjmiSfujRjOm/6WhxD0CszXxE9rjC+wB9QFFFOtxZ9vK0KK5j9dBqOdUcojSTIB9TJK
	 f0/1KGAP4InqJCJ9ROHAFuqeSpJPTDjubcS2CxDg7Y2gkcmhmSN29mTd3nDO4pXqfVje6
	 HI7Xn0vStCRdwpVT0weYfVjE+zSx7rT10wtVFrD6KEhHP7bx0wJS79hbs6jBHloPefuRw
	 5DoVyKM4aO3GFdsmINF3xn3zIL+1LUAhp8Ns2TtjLByntEnRuIZljDFS01zAi+nasRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gfB9hpyY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cU1v3A9e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74295606A31C
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 11:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74295606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gfB9hpyY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cU1v3A9e
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UqB32375740
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 11:02:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c9Vm+3dETa8ZAAUe+w01iyPyeiTpFPL3AT6fQhk0QNQ=; b=gfB9hpyYyrnBJ21k
	/2W9/h5NqAxaXiyFiYPnPcwq2JdTr673u8qE0uXMCuYHAD3yn4nULbGRNdzvQGPI
	DlKEkfeznTn/tf6NqV9ze3unZJiBbzlmGaPTL0BEF9nLvnawek7obM3res0UzViE
	f0FcW8PaayLgGIRFgsYINNtV66oLe7q4BYFVfH4IR8w40xixhIJkp8ZJDK7l8hot
	SWGrMET66omYbs4VR1DO1BO39OycR/rWPua0O4ISgqcQE825Ajd0ZLJUklwmHE+b
	QGBvcAgRNLbmd5CMomYLMl0XugQV0QwwQh+LsYcNJRUaNUrRqAg36YjKmtDHwFhK
	y3Zrkg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0re0s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 11:02:04 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so391985137.0
        for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 03:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796036523; x=1796641323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c9Vm+3dETa8ZAAUe+w01iyPyeiTpFPL3AT6fQhk0QNQ=;
        b=cU1v3A9ez2UIv1i0bpvZCqqEs85n2de7j2NHi83E/mOg8vBEdq/SV7CAysyQv9Ktsr
         pAcQR35vCHXjFnF8soxNIn2fv6rwZKjrp7LdcGgwbbvztYGBc13E7QAZ2Z90jatvFOZb
         g9PwkAyRBvF/UiK0QB7NmCnDMWkz1cJvzyBKhp6273JVWTS9KnaqMRrAp0gxo8eJXg0s
         aa3Nxo+beNOMY6yKK/QBNUD9tjdp6qnbnCeA93WZO99YuOyFXvQfDHLEhOlg0O9sU+aJ
         WRzufhRh8KLKvMoVRm1UP7faQ3BClW1gO9L8945fo8Od5OnE1SlUoEj44RtYa409zGuT
         jrOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036523; x=1796641323;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9Vm+3dETa8ZAAUe+w01iyPyeiTpFPL3AT6fQhk0QNQ=;
        b=XJ7AOufHQiU/fc/FdtySAAZBlaZX5MKdxlflfw9PbQIgv4S+ohWuXwtJXBjBwiXQ/Q
         6XWmDsK506EJ/ae6F5yveTbUHas/lRIVp48FfarpEI3cPE1h2rxsZ7hIdXSayAk8xr/U
         nKk2aNfddVkyvnrpIsHoUEKMh5yfMCwzkR1eH88EZQWRj2rgW+Bycimn9CWoNqu1tL8L
         ifNW2xAtva3D5ud6KwhlIwRCH7Q4H/6puiFESD9F5QYtYJ4/pgBQISnYJogknCFND4Te
         mjmwFjLly8OIwr07F3nn1qwgxqFUWU4LImnbWzOH4lBC4wrZ4Y0BQreVc5lKLNE2JbNl
         vSQg==
X-Forwarded-Encrypted: i=1; AL+hErHUQM4bebCZ6yMDaHVP/Xf3NNyiP+QSCEvjNiAxlaaZVRCKGOl8A7ii5CNfehtGt6X//9hhH9uXX68Pjg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+P8Tt3Y+HVg62jOQfwST7/QqHt7LwK2lY/2JvksuBqRLo9PMpe
	760LMTIwdgpG4YyP64YV2asDjLiIzNwKkCGCS/9Y3bvP6HAgwh+p0O9u5tm5IZC7jTbT/iyo3Ir
	zVghAHTvTnWihMjXq5bUdncSC9yAC1IXi4SiSk182qL8p8STHCS2wV22l2XDn3o4b2A==
X-Gm-Gg: AZFdTZdhRwDtK17O7u7ZMzU4KxyCmQIJGrt0OilXZN7+IUq5eX8PIiAd7AzZjqwhu5B
	QwMxObisc1Y+7Pi8G+Sz18dAWvEgyTM9VeuZ6qYTyTXfKgt025oy2/gsUYptkkdIXE1VBRQioVJ
	zI5EaVqzPZtOY2JwqxqjKnZ67G0H7osFn5SQudsYmwleifa6B9nxD/ONkoYvgwSP5RfMu2KZeUb
	lZAAp65ggkdKXoYtqh0fOIM5V3aNA/u/2lOm/XTZdwCLD/pJjTYtfLLqsMmPXPfFlCwQHu7fjr0
	PrlzQa0lOjU9x8tPrgE0kNCVzKVw1mLfUSIawMItm+DsxBf4yWz+m4gQbj2IyReGP8JI10VTbAY
	pDLuLLm+Qo7XAr9O/rvVtj1JYUSiN5Dj9bypMBW0HRVl73R7N7vxAtfhehiDV1SdOUKwHtWk=
X-Received: by 2002:a05:6122:25d0:b0:5ec:2394:ef94 with SMTP id 71dfb90a1353d-5ee8ad0fde5mr22261230e0c.0.1796036523312;
        Mon, 30 Nov 2026 03:02:03 -0800 (PST)
X-Received: by 2002:a05:6122:25d0:b0:5ec:2394:ef94 with SMTP id 71dfb90a1353d-5ee8ad0fde5mr22261170e0c.0.1796036522657;
        Mon, 30 Nov 2026 03:02:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66053sm1147210966b.19.2026.11.30.03.02.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:02:01 -0800 (PST)
Message-ID: <ae9fda95-6144-42bf-ac4c-ed9c59628c40@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:01:59 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm7125-samsung: add fuel gauge
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org
References: <20261123-sm7125-samsung-fuelgauge-v1-1-edcdef00a6ef@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-sm7125-samsung-fuelgauge-v1-1-edcdef00a6ef@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: b-0-YwOuMnwgtVVt3vjaF6RNjgFa5dXk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfX1TNzR/gcmd1E
 OLrB8AWLwb/zP+bo/waqN5MQcfE4iBYKh2XepzBrBuuLp/YOymPAbftgJzllcPqMfyu/oP+H3I2
 kO5J7QPRmAVjLYimwlhsoAKQu0FIjpU=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d57ac cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=v3K7HLyMXAJWFF0juRgA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfX+e5UW3Ug2O/O
 HnfPB6G152f3vgsdkzSrC8TToZhzXUmdZT6N6bWoZXw8+oTPcrnVQ9iCHw5henY2Wpde+L/FNYg
 Y30GjABqorlzASq6DqC+GApUDchWWhCN1+kd9JIXMltxO6gzRf7iIednlVXP8C/ZDQ4rqhKzjMz
 Rsh09a86U7G4bJC8+MKVpoeCoEstWST12BzYm5LKVjs9x8uz6Gm85qLlhIb2+zwFUkqQU3zk7qF
 2yAt5xHN7ehkEg0sh+TnuTImIpUeEmmZBHAM7gi7GGVebuqNilCMyuZ/7eZYC6roSbsWmtfqXNL
 cl8mR92DWfFbwHkKBXGE6U+kyvJGWV3vjLFF/8crJTKzXhgCwaqpLdXpmEOeqEC4hIe+TuBrYZL
 ibaHdvPUOAbM/tf33Z61KBRNcVo9Vu0T+zUOpKWFyeJDPdsKoZp6x5C3XxLtqhOVQDQ8neAzRyJ
 gIXacclAsda3iq9qt1g==
X-Proofpoint-ORIG-GUID: b-0-YwOuMnwgtVVt3vjaF6RNjgFa5dXk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300043

On 11/23/26 2:02 PM, Erikas Bitovtas wrote:
> Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC,
> which includes a fuel gauge as one of its features. Enable GPI DMA and
> I2C controllers, add battery bindings and enable the interface PMIC fuel
> gauge.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---
> Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC which
> includes a fuel gauge to measure battery state of charge. Add device
> tree bindings for their lithium-ion 4,500 and 5,000 mAh batteries
> respectfully, enable GPI DMA and I2C controllers and enable the SM5714
> fuel gauge.
> 
> Tested on Samsung Galaxy A72. The driver reports the same SoC and energy
> as on Android.
> 
> This patch depends on a currently unmerged series for SC7180 GPI DMA:
> https://lore.kernel.org/all/20261112-sc7180-gpi-dma-v1-0-2a8eceb49563@gmail.com/
> ---
>  arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   |  4 +++
>  arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   |  4 +++
>  .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi | 38 ++++++++++++++++++++++
>  3 files changed, 46 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
> index ecba5be8164e..cd58f1449290 100644
> --- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
> +++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
> @@ -15,6 +15,10 @@ / {
>  	qcom,board-id = <0x22 0x6>;
>  };
>  
> +&battery {
> +	charge-full-design-microamp-hours = <4500000>;

This binding:

Documentation/devicetree/bindings/power/supply/battery.yaml

accepts a million properties. Does your downstream tree give you
data for any of them?

Konrad
