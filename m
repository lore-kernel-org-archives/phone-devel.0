Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645905;
	b=zabcDcAa7d6Y+CnsY8RtMPzzTqXumd8NjoVbOTQnmhXTeIvKh5CkO2u4I7RsUrRfGkKu
	 fNoCCNklN3+ebwJyGIzYX9rCcFqpYVckxp1WPr7GzIkYHBBJymp+d2WmzQUO4LlBs6nHW
	 khM6vo/QczHWdcreELyxrgoVfi3R4VsttYMVDDDCFmmS/wpb+VXub6RwQmk44Q4IjVdJx
	 /4XS2ZxQw9/jUfiQF0oJXzmCUHZ3WRAplhjrrfFEPiiJZor4acqL1DFgHD04l2b0RHm7J
	 3QVhrTKjO+JkFXVj1eOyfQuwRaDG6k6IMOunkO85s7IsyzAN3clxGxpN+z5XN8HcT+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XjL9bSRlLAgEyboUj10eflPxytHpWRh1U7WxD82JURk=;
	b=tKnlXwNx7xdBPFxFbuEI0aC0D3jVTZm6fSlC7TXFanyZ7wM0X25Ydvo51XyezZeQJwpY
	 yGCLAV2fByf0Tp9+Dd9OASAKFe+C0lGZY9kqdq8XxODzvesZqjmfvtu/BIIPtaFoDbq6V
	 mrzYJxEa/Ot13TNUyHoYpzQP9WC7mtdgJ97yhN1mmdCrtueH3KsDIIS7STzGx7OocKWvv
	 rZL8S8wIrz8lTSdKohkdrvBvdEKYcslezAMQodAaNuyilVPGD5EVHotKfw/0NISk0C3B1
	 pOJe9fNQxGihMRiE+HhrG765nmTXCjZKeX0RQiLETehZ+wBgMZ+YUVtOebdmyk3VfqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7DjmNBS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PUpF0LiY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A36606A31F
	for <phone-devel@vger.kernel.org>; Mon,  7 Dec 2026 12:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A36606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7DjmNBS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PUpF0LiY
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQAgm4162314
	for <phone-devel@vger.kernel.org>; Mon, 7 Dec 2026 12:18:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XjL9bSRlLAgEyboUj10eflPxytHpWRh1U7WxD82JURk=; b=c7DjmNBSG1ZoVyjs
	L+wGc7wmrwdzTXYXWnEPwKRP1GazP3wCCYOIXjRcOIsAq/99leVa9ELIaKSdNEoq
	JxWu52PW7LC4m+rZHYHAUR9V/m3j3Vg6WhL8RbOI+YPQcJud/5bxyS+Pb48PDKxu
	bLN1jQHxEJd0NgDQvaoIfEJ/Uo1fnuqRQRn34/xvF2DfQsKYB4mzEligEApS2ksE
	zn3KGR0ZkGQRJZmBSoKV9XCmW9pIEnyF7JezniQF/PhFy6H+wxfPKtxyz2w9ialM
	AFi2Ze7hLLZkCJkP1HCKOM1dFX0gnrtkGKm+O2OXW6iRJSqUVoJYwGGAeafp6zoQ
	7KqmmA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt0g4a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 07 Dec 2026 12:18:24 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55c4997063aso6367021cf.2
        for <phone-devel@vger.kernel.org>; Mon, 07 Dec 2026 04:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645904; x=1797250704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XjL9bSRlLAgEyboUj10eflPxytHpWRh1U7WxD82JURk=;
        b=PUpF0LiYJnnwXNEF205kgAZOoCP9lY+NfsGSGHq7OQ++pNHxMO19JpkWtdonRPdT84
         uZoyvJMy8P1CLApQQ4XjkvI79rDRDaMRkUMYLB/13kuTHvExNgfLufpQrZkc3oH3Z2a3
         QwxXssHTI+W7GmghI7lgzrGh0rknKUqZLKRS5W9/W+CLbxKf+z9A5/Rg6v2iev12KwMu
         MjGkwZ9+xQCjZDPiPqim8GvaZfejOlz588LHf+DXQo5bF8g4DJYqCx3ElWO4WJOcSG70
         PXZ8yFAbXpSHgIUMT76qe90ZEPpzUExHDThgyM8Q6ljkg9qenMuXpcg7o29CwOyT1J1Z
         psfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645904; x=1797250704;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XjL9bSRlLAgEyboUj10eflPxytHpWRh1U7WxD82JURk=;
        b=sseuRbWKmog0jntZpUZsox0u1c9L4f1MIh8CftmOHUIGcvIRJyri62K+2FYGL7Esgl
         QcWSNGzRxqC8FtMMyS/slRLDOv1MmnydkUz3Bzp7Jn3TqsjY0yIcUkCH7f/D6+cuQA5y
         FZwq2+/sDi40uOXeRqwq3QK31Fcwzyzr7WRG0hbylrqIXGNLcZkjFyYNP4X8pH5/YHc5
         sxga8pe492A1hXg4KEU0W9Eyz9sjr8WfurbWXesBg2Le25sK4OAxgtdgoWURql0uyhmf
         /tvogpUlyhyKIG32i54pQ6SdDhohUxHWyHiZWTmrNpwz4+xxLzFx/svye/p0Dj8lrgpl
         Vmbg==
X-Forwarded-Encrypted: i=1; AL+hErFW0JNULcShPXXsHpMqS0vk0S8eLmbxBpjZgVP/1j6ZJN3S2J2L6i31VqeXrKXzJyHLU6evzEpZf5w0Jw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9mKHGoJ1dQe4fJ5G7csnTPC6h9g3xifCEiQr4cAPi2zBKqW2er
	WTn0OtJU2FzDzgtdrHdZbVjbS9xWZw2EKqoBxvukWArsufbFprShEQ0IaZitf1hGSJOeMHpWYfG
	fbQ1uCkng1g1iX6TgvpZ6vBRUoalZlwkcmGcyjs2rFPLOvexzMupod9cpv21OGJJubg==
X-Gm-Gg: AZFdTZeidI9q4cByp7S/Zic7BehVkLjWevFvUoJS/eEl/EN9bZEiUiN+Kza5vwkquvj
	gA9oTF+00AiqFdVlcWSgtsM1HqaHM77CStG3L6CXl3GSHD4W1xdqxWzFDwZsZLrGgDVatSi0F/M
	QILiVPfW3iH8EuUJdR3kQzuoZzMBk6z7vK88lYmt+o5SgfvAOUVkxMjzo46OUQTnhowVXfNMIa0
	SwL00em2mOdo1CRf2xwRlUEWfphwlN7AhT9DRETBjueyU6lg2frTx5yE3tOzEEj8KwCAiJOEdIf
	iFGpj/g0H9zMVx9VgcwV52VXzzyDNLY8C4Rhh/q1p6PC/MpQe7ix2hVP4jNmvasroOVTPlvTAvq
	z3LFAnLOnwipaPp/PWLSYERHeLRI725cwVj4uIo/g4G0GNugm5HRfc9x73ZtP2WBy9XXIsw==
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr116536081cf.3.1796645903531;
        Mon, 07 Dec 2026 04:18:23 -0800 (PST)
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr116535621cf.3.1796645903063;
        Mon, 07 Dec 2026 04:18:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fd01sm422523666b.16.2026.12.07.04.18.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:18:22 -0800 (PST)
Message-ID: <c7abf69f-eab2-45a5-9d54-2e409c48d7d0@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:18:19 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sdm630-sony-nile: Add missing SD
 card detect GPIO
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
 <20261207-sdm630-sony-nile-some-fixes-v1-3-14a00d0dba79@minlexx.ru>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sdm630-sony-nile-some-fixes-v1-3-14a00d0dba79@minlexx.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfXydQfjOUmza7i
 d3LajJFeCsSCNt9EzMK5YOdwv/UM2Zj4gwfvBCt5Qs8eu7qPLQg/mlJHgUcp011wiY6SgeED1mg
 5CKTN+ZXXQjOIcELMn/mMqm0Qsbp4nY=
X-Proofpoint-GUID: DZWcnZ9FIUNtnEuwLiAECvKXEauZPs2h
X-Proofpoint-ORIG-GUID: DZWcnZ9FIUNtnEuwLiAECvKXEauZPs2h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX4Q7EPtUkgq/c
 PWLy5x7pWVQjidEYHa1cPWWmmYxUvdGb+UhvWpFrI8tQN9nPYXB3cj8fdznXlOF7napSfMccdcG
 f1LiyIbUyaQ4896W+pu9fUmDy+6gVjHwj5sZbODvFE2krCllp0WewdNNWS2TJZsNjWZBYupH6Ih
 6Yl8Cx7axIJCD1P3Kc3iqKOsL5t8/y2Y+mxXBbfZJ+Cm8jMUiBBmVbwGGZxQBX5eBx9Y6U2kcK2
 tDC0vCX3pu2Wp5hhiRf+LHzNHtfMMLB7H6gIgmSugz6Cw3byD8RvxajUb8K5hOUYkjKumA+rEyO
 XafQyMv+WZUuzgxw7JXJQrBoe7vK+zIfgpuuF3cZTn/OsCByfeQ+bdDyH+gLFCxiPlNX7XYkgrQ
 44s1zn4d7aExWIiUYC2f2EgbRWEViMvDdnwGa9YVPtcm2/59kE7SiA6HzQNQjLBLK1o9K1wX1sf
 wN1wpxx0kwmf3kUrF0w==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16a410 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=ZEkBDfZtAAAA:8 a=EUspDBNiAAAA:8 a=RaWDrJyAbOhMz-3v9DkA:9 a=QEXdDO2ut3YA:10
 a=zgiPjhLxNE0A:10 a=kacYvNCVWA4VmyqE58fU:22 a=IqjDwHP2KxQYjTbYCZGP:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

On 12/7/26 8:08 AM, Alexey Minnekhanov wrote:
> Similarly to other SDM630/660 based board designs, and also according
> to schematics, TLMM GPIO 54 is used as card detect GPIO. Missing
> cd-gpios does not cause problems for linux (driver falls back to
> polling), but is needed to fix SD card detection in e.g U-Boot.
> 
> Another note for Nile boards, due to combined slot with SIM card,
> this also can be used to detect SIM card presence (schematics call
> this GPIO line "SD_SIM_CARD_DET_N2").
> 
> Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
