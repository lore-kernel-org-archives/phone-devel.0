Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304872;
	b=R4N/r6vi/q7nGfDczHyAhww0YkHTKl349OpxQV8SyMHvIhgwlEx4c77PEK4+b3jvaW9b
	 JgRqu7aQJwP1+uDGxsfHYHxeUeDeGGGyf8+eqQQdFkvEhAPwstkYy65jRh8BzNk03YXG9
	 GSoi0lCmQiobYtd0msqgSrXioWUNZxOk1YyKyZ7fk1UTUEkgudjytXFbjA+KF2nsjwBxz
	 j8w5LVEruuJe+l4gF34G/At9Tv29mAHpJSE0FUsoI1PihTK+zS2dmICPi5MFv9+OG2NMG
	 RqSG9T9c6DItqAPdgkpd2AxGO1pF8Lr+YkcsHn3la21uOkHJZ/07YPtzyM91r3q2N9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304872;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8fQN3bP+avPPwsjmuXt7r0ZKApnOjuY6YAvozhUFCe8=;
	b=KLaMSc87bubXzCH9kA3pywkzVVzfM2jx9/mthkj9AjqyA6z6fR4sdJPaPVezf6AW5RMq
	 bXkZMQ0tO4ZDHpeVuOBb/Bp06U4RuLInYJSkrWfjgNCFk+Z/3KJqlmySbdXpE55+mc7O6
	 ZGJudOW9f52BKtBT66aDbMGe9YEeCPINtzQMbVFSci4MsrE0Lrc4gV6CyvKK1fbA6LXWj
	 EdWEZWqpVrquZhYEO34tBxEfZk+jn9LEXWa25XQasFstPIegG0eA8yIBn/pOs9r2ngJth
	 tsNZSdZjGURLDl2Bu6k+csDyLVrKKvpWxRqfH29SJWuaL+1ZWyvXSYnom9Leb08YWpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AH9SeKq/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TgrtGl2y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8F0606A32D
	for <phone-devel@vger.kernel.org>; Thu,  3 Dec 2026 13:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8F0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AH9SeKq/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TgrtGl2y
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DG3Ux186066
	for <phone-devel@vger.kernel.org>; Thu, 3 Dec 2026 13:34:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8fQN3bP+avPPwsjmuXt7r0ZKApnOjuY6YAvozhUFCe8=; b=AH9SeKq/e+QI/B09
	FP1Uae0ED5OYegxIIlp4Zxyqe4JBEWcSpKx1oe1Q25ZB/jfORKZupzPqTWWogjz6
	eD/GBW5xl2I9oRAcOAorTOBLLyek1fFCSaDKsEUqHUua8Jhc2tNuGbpMZ7sedz6B
	IFKul/O77/36WBMLoaS8D3RLkiCRSXWYn+X6MZQPimruvvLe1uEyBp32aX99PrPW
	9WDXWgPpTPN4i9tEux3aPE5c/pEx4WoKdQDvWkJRnvEr50eC8ZIdiM2r2SzjTII5
	2fTsn0F652aq0bHjgx7H655oFjTRG+2s+nE7YMbT1s39+lLW77Vpcl/KkM4ijjX5
	zV0b4w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395hr88-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 13:34:31 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949664eec1fso204131085a.0
        for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 05:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304870; x=1796909670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8fQN3bP+avPPwsjmuXt7r0ZKApnOjuY6YAvozhUFCe8=;
        b=TgrtGl2yAj6OfKqp/aMwyZJ4ToV3VKtRkmKpt6T8i56UOeYB70JcjdK6Kta2d4SQUI
         9u2i9mW0E6HZnip1d2raq9C6MkEnCbQkKSlhFkhHO+JEF0AjqAkqLDlL4qoV6lDKn82k
         abf74VHGlCCPFkLFCoQWdzywyyeSsXMcM8BNc1Hc8Sr4sfySz7UWuW6CNoAZmXXFM50E
         MDsUCTshfq3OE+VLvU3sa5+ujbfsDUYgWgw6zS1qEIl8p1ED0myH+MIVTtj+4BOlJfvT
         LjVIBYdezh6xGsGchBwMHDu+RgmIFKGJ/lgelE2Cav7iTJ7xneSJS/XwLmucH2JBH6Tf
         ENpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304870; x=1796909670;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8fQN3bP+avPPwsjmuXt7r0ZKApnOjuY6YAvozhUFCe8=;
        b=EA7dtaA84CY5TTJf++b0Phrooj8ZM8Mzt5gn7xKK2Y3JNNCvDNWCblYhY8gscUFokj
         xfUG2j9RiEvXfxc+SyBpbD2ejQjrIx3LyQ9rxiIp18X7TkF/3tPjSl9HcJItLsMGJU0I
         fGUuxoAa0eqPa/+Ous05vSBeMf2K7V4gr6O29qyQPtFxMYw6wJ7JUmA8n+WL56R6C6dO
         AMXuqcUlekrIL/Hrs7iBoZ3g7W+btbUcY+72z8CqRXP+PTWUn0czYetXTFP9Y/UyDMKz
         OX6iPcPt0Kul5vvH7yJhXbI6eMgZGhSOSclUKtZ88B3CgbdiAAXCJ3XvHo08CbXwtR5H
         za4w==
X-Forwarded-Encrypted: i=1; AL+hErE+mCi68Utgy96xosp8yrBhlauw3NIXENzHbAgdeevBd4ejsAyiummjnA3vYa1+u0a8qdSLGHc23yY8tw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9dhCwv/cRckcwNQro/2ZKieEXtrMRV7fAgZVQrTybUGgs9BJmG
	VtdtLlBFSea/+ycYWKgcDe2xcsXpZvzrc2J3qDAwy4+l7871rkEoELJ6fpAIVqfFHlDkrhNtvQr
	JHrWMfxo7VvAgqnuXbrDmSJNSiUkjAc7y97ShuBLKtQa5Jooc7+ztlK1mR3E4D0U6R/SV+DUaTg
	==
X-Gm-Gg: AZFdTZeWJAb9mvOoKVU5hEfZyzxxk4bmVyoencLt0u1XYrkn7GMNefkeHSIlP+SCsz4
	MOinYooLAe6zUDCmzYOiBn9SWL0P8MY9ll5MtogGc5wJgoh3uIuiGfT0kuX6NQ9/K4HdoyL91bM
	sOw3N9vu1D4HmAmaXgoJFahDlbtTMjzcQrSI4xRI8X/VhkEo/Oc/HQkX5M64BElT1fPGL1+/KxZ
	cjuVaycVUWmxmgSJ1cgYVFyTzBw4bmIBuRQ9H48poWPlxohPT+OG7NAn+WDKH5zq+856qX9vaxc
	JBeDI04cojAGW4ykauvK93imZsdnKP1aRmSGiAiUMVLqgciKlomFKcH3VKssZw2W9m7WOmCu9u8
	G9j8n0J2ypxv7895QPgG5OVBDGIKmH5DviCB/b8PgxBYy+rc1b1SWDmQfIJrT+71KCkA/Ow==
X-Received: by 2002:a05:620a:318a:b0:949:7a4f:1604 with SMTP id af79cd13be357-94a747037acmr347706985a.5.1796304870408;
        Thu, 03 Dec 2026 05:34:30 -0800 (PST)
X-Received: by 2002:a05:620a:318a:b0:949:7a4f:1604 with SMTP id af79cd13be357-94a747037acmr347700785a.5.1796304869929;
        Thu, 03 Dec 2026 05:34:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb34386705sm9701548a12.35.2026.12.03.05.34.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:34:29 -0800 (PST)
Message-ID: <8257f590-3e5e-4d74-8f4d-32e4895e4702@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:34:26 +0100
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
Subject: Re: [PATCH 2/4] arm64: dts: qcom: sdm632-fairphone-fp3: Wire up
 PMI632 LCDB
To: Luca Weiss <luca.weiss@fairphone.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Val Packett <val@packett.cool>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261113-lcdb-enablement-v1-0-1dc40b49ed82@fairphone.com>
 <20261113-lcdb-enablement-v1-2-1dc40b49ed82@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-lcdb-enablement-v1-2-1dc40b49ed82@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b116fe7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=G98G56w7gPAcIS-rPTIA:9 a=QEXdDO2ut3YA:10
 a=AYr37p2UDEkA:10 a=PEH46H7Ffwr30OY-TuGO:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX5JHVIkREh8C3
 d6dEz2yaEk2UmYNDorWGqPybbwEeVldmpssM4u69mVEsqP7ZB3iRj+ZvHRnMN8MM1hrQ3EuJP2M
 Ju8jsQkeYrjNN1enajO4Av6saQCKGuCz2Sn7xC7TnMQg5J1EcWYUuF4aGuiKhkFAr/vWeZPmbR0
 dThqkgu5YJDkIWqFa45rVfa0GT5Y+bU1fDnNVrGmwDQo5uLKsHOThDc6FVBM90qbbK9NpNQhZ7y
 b4yM6NKa9f73D+UIsYAzAnBb+8hSVmIhA/iEgjPxRCviQjP1jaH8ozC0BPQq+LtPM5qEFU+a3JZ
 9raMjFiflHBM1j6dPzAq8Iv1DIEX90uH5UtGRdO7ragBSE9ZqF3K+lETu8mFbpPSZbO3XPf5vlj
 NUYmWU7tYgevCOlJbBt49Y7grFochXN/YKB+ojcEWQdWOrrLCaIEVlspAzzZhIh4Rz3y+7178O3
 7m+r5q9QZkxbN4PUpwg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXxHAELjHlv71U
 5v5BCuyG8sDkyi7b46+tdVSfLiGFjt0z1PxTXBtrH/48nH1hmyKmn3cVnXKZqgUIlFNYV6Jrbi8
 kZlj2v5fEun4MMzW+wi0FVjhiwZb97E=
X-Proofpoint-ORIG-GUID: hRNx5mBJKOupW9Eh2CSLcRuyCTjEhbEE
X-Proofpoint-GUID: hRNx5mBJKOupW9Eh2CSLcRuyCTjEhbEE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053

On 11/13/26 9:16 AM, Luca Weiss wrote:
> Since Linux has gained LCDB support now, wire up the LCDB regulators so
> we can turn them off and on as desired.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
