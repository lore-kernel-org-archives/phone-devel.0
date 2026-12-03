Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305953;
	b=zoGyOVPOiT/RqX107kyiePqKCx2IeMnyoXg9zIbSE5vtWbySTff1KvPc0eHf8BVRbBpB
	 1WSz+K4qtz+M2Tr7njyLexgW2V7jdftYIWiNmkL4McInZ88JrsOe1wsYqTjp+ZrpiNNAT
	 IY7bjrQxTEyWqwYa88j7xL0U/gdOo8kA2pXyY0jSp6OggzHO8R6bz9pu3nVjeByB260YZ
	 e5SoQ8v0iEp4S7s8BvmzOxFS0phYE7irM3Zwf4/EYIJA21JI2VSTGC7jNzH9SvlGNcTd1
	 S0vdsw29q+euLkCl5vuvr0vfPQFLy1widnWgE2PLuW3Ao5btRUX6sGOT1naPmIW7Bgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w0xjny+LKG6f2/00FwkqcXZq6qiBl/MY4MTq147NtAw=;
	b=1bixVULpEFZ2iATCSUXbPpS9DQIqUIqq/peAE5s/lUQkwvOalrXp2COKoOg75+fr6UW0
	 Ic69ovlRmjXKYCaEuO9Lcs7sgKLnfLWc8RyYOCqTM2+eejrnpPkmYKff1nUDokV+k0j7q
	 v6UfrORjqMTO6OTESai5JU/RAUY4Ik6ZQpkqP3Z+ZUrueE541cXpm8paiHfHmXxsSwblZ
	 p9w3nw4BW5uCS1oW8DRMNmRvQcdB8iV5btlfNFol0BjxMDDtq2J43+aacQzLCQYzXXw9z
	 n6KPiXXBnzSLJzLbAz/MNAlPSuqdCnjRE1FSOgFvzo+YC2F3ZbxdDmuw/h5YdZ2lDZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TiJKuc2G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwLD+9NX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A21606A32D
	for <phone-devel@vger.kernel.org>; Thu,  3 Dec 2026 13:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A21606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TiJKuc2G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwLD+9NX
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmIa03556972
	for <phone-devel@vger.kernel.org>; Thu, 3 Dec 2026 13:52:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w0xjny+LKG6f2/00FwkqcXZq6qiBl/MY4MTq147NtAw=; b=TiJKuc2GMqi2wx+k
	FGtO+jXs4gZoJ6iOiFZtWg4q8ktCRgiIulrUEU2Ca22opKaVvIdce3D4HQi9eVBk
	FMl2H4Qn6qfxpXY0i7+BiLNl4Nh88UTP8N7pK/AWTjuxtODupMXJWgzofdUzHYed
	aaetOSi8+KWq7GlQO5joTDbDjOKvrglanNlrBE/IUXSvqyUyWuhFLVp04mE8/Od4
	vEoVvFjAdwwQQQiNY96Mvl5o6dtb6JmIhmFOO0ikolTPEKXTk3gsiZQKJTOE/bEL
	7a4aleGjXlf274jM3xecUFuRBO+OoZhBXfUdSquVvgL1tQ7s1dloCZaLO9AQusBv
	LFQ+FA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41rn7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 13:52:32 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5eaab6f56c7so895540e0c.1
        for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 05:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305951; x=1796910751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0xjny+LKG6f2/00FwkqcXZq6qiBl/MY4MTq147NtAw=;
        b=DwLD+9NXuWPIwgdxWvRufLQc6bDRkfAoXPanZ+rSrXczXFwJ2YJEJfgBg7K/znKWMp
         tUwBFoOgMC//nCP4kQhIYfqDHUHhHLSbf06u1/bHYHHrbUHBifPcHEEb332gcM3ASbjl
         fkSP4EwiwkoZzUIcmHflu04QHW65FB4HAVAMvEKSwE/6xb61Kf7UfhHXJFe8Xqv4Xf0a
         zCsI0N/acfs6Tq4rHZU+P+lHiqMjV5pxH9usj6KTZ/JyL5rmcBTJadOH9NM5109wZHvP
         t90ISqvPsPwPRdw3JjTTNqS6thfNqLTUyD1tvbHaLHlg7Lrs0sIEqxBv5plQ23SziTqL
         N1IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305951; x=1796910751;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w0xjny+LKG6f2/00FwkqcXZq6qiBl/MY4MTq147NtAw=;
        b=t0xjRio7kRFh6lS8eL7qgj/ceNeSrLDUz6Jtn/rZ0da13SED+GdXbfAIUX14RhUtjG
         qBwhe/yQnaytmZ7ErsiIwHRbAE/sypwkHGh35+t51M4c6SlJEt6Xy73LlhFmVy+vPgSR
         +tQOxLNrPvBD6gJ1Zj9ad6s1ebAAZ7LUxoVTy7hzvcmtRHTslY2eNaoP+Iz40kUcgvhg
         CIYmEzzONoSokHI8kQRCnCJmz6pIvnt4/rXsTl42fV9rlJYqPje1nDorgmQi4bToMClr
         ckeAYvbQGxRH5xHyxUTQpoNXRcW3XnUmAt8P4PVmamp723WSaruSusQu7M2QXqF8LYyU
         NgrA==
X-Forwarded-Encrypted: i=1; AL+hErGOq1SOZ5OpHvNk5h3Nky85MPVRhEqNmST591gN9X0ecSJXOBI33hNmg5PAyfhnI/VBSvdILeHekNBJhg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8uNmbrqt7ITmHAgCxONY6wucsQj0LW6A0eVWSa5JORbst3j6y6
	mnnIijlnUEWyBrFJuWNezYLuA7vZ/1mrVAENzO9jLA0WqZmMt2UdyvSRS+EvrjLqmgiVHI6i+1y
	n3J7xORvs20dRzmvOQp5RLAVK1SoG+ky/w4BpYwA4vtHnDW4rnc+x7Bgvo/7BKEpszA==
X-Gm-Gg: AZFdTZcgU7aPcani+gYtcLgEyZjyGqzzpLl0IucB2XSToUdSi1klOeWlMroxdPoE/up
	hr/GT4T24CMxja0W7XC4fHILavSiuv8WD8UK/mdh1NA1pCwbPpDYovbzqdcHV1pMXgU1a9ZVAcM
	bdVqC3W6qOE72HdHP8rFkiw95YXtXyeSUvMEm1PbCEhR1AdF45TBsDQJut9AcY07TZvVYf1L5xS
	NutPEXpzCdDUrSaCDwcVai3NozzjC8f1pIqNUZ97HaA9O80D7a4b4PoUONX2uBRICEcXcoRMols
	ed+KHFaDFnPpR0fCb2Cr1b0ogqgTI2G3Q18SM4Z0peJUVifKaVZRD1hxu6w3AylZgmnsrf5WXTD
	hbMEHz6vR1Y4aVA4+A7E5iJs+d+DgenBOf6atPhbce5xRLL31lfBoL4xTLVcWKSGxGxub7g==
X-Received: by 2002:a05:6122:500b:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f00f7a6597mr950899e0c.3.1796305951309;
        Thu, 03 Dec 2026 05:52:31 -0800 (PST)
X-Received: by 2002:a05:6122:500b:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f00f7a6597mr950879e0c.3.1796305950804;
        Thu, 03 Dec 2026 05:52:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe3b0sm1468510566b.8.2026.12.03.05.52.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:52:30 -0800 (PST)
Message-ID: <e0be0b6c-6ac8-464e-9556-4505211b3f79@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:52:28 +0100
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
Subject: Re: [PATCH 6/6] arm64: dts: qcom: sm6115: Add Motorola Moto G9 Power
 (cebu)
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Michael McAllister <me@michaelmcallister.org>,
        Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht,
        linux-kernel@vger.kernel.org
References: <20261109221453.658316-1-val@packett.cool>
 <20261109221453.658316-7-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261109221453.658316-7-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b117420 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=IYARjNXci0ppEEgDRxoA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX/pW+WiI4TmGI
 SuOQvqcbfAlcPbBBPYujxSXx8zqPcY91mgiyjbdgpLEp+Hhyqyn23GYl52JM5aBYL8+7E+YcU9F
 Wtfkbvxozpglw5lfbC+cvfcJ0A6ZBpJs96pmu0tM6DSg7hLRV3GJoum+6iQFf/XXNGsvDKVvmXv
 c8zjlzsREtgWBsTKonsi6FmLunbt14pslF5b+xk3nRqhcEG+/LbRzCFzYCDinBOZ/FV06LMg2dx
 askauU3foYtgqhEBkb1QCuphTS6axXSOOkEsIvMPYjrxRx5WkIlIlBmMrRrdIpRxO8GlJb2YFkO
 WiZJMRHaoCvWq83yJtyV4t+PBBQC4Qzb9WZrNLRgORdhXDIDrL2/1c6WaTt0PjozrmXafPLA3RQ
 pG+HsfSeViXorpKwohvfXvf1W3zQwV2ZtCRmIoD6r8fTPe6Na8OLbgBerAI2/x9n5Svtu5krfoA
 VfJz93lOWROJvFVFV6A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX6L/YLRPupMig
 PNPAk3PrCGmIXwi8uiUVsReUlxkA2P/r7+ZXMNTxj7QhhkfN4Ue1+MhOv3yVIeBm1VzPGS5JiL8
 coA/uBA2mmg05/b8K5JGi4QLGRFJCcI=
X-Proofpoint-GUID: ha7ITv-UxZILgk4BN6IYZzA_Z1VQF3mK
X-Proofpoint-ORIG-GUID: ha7ITv-UxZILgk4BN6IYZzA_Z1VQF3mK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030054

On 11/9/26 11:14 PM, Val Packett wrote:
> Add a device tree for the Moto G9 Power with the Tianma display panel
> based on the Novatek NT36525B DDIC. The panel driver will be added
> and enabled here in separate commits.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---
[...]

> +&i2c1 {
> +	/* awinic,aw99703 backlight @ 36 */

I have no idea if that helps whatshowever but I see there's a
aw9970*6*.c

Konrad
