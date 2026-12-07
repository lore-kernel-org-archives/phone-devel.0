Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647670;
	b=w8jeMhaNGB7KkGi+Z8ry9X8zd7stXWiFeADyMc8dMYFYgU9VfZRn/aUILez4NBmzJy9k
	 BCWC90R5kw6ju9y0EXh5nUDikD8wlPgeRdiq7hTVIuUublypIgCQmLgtleeENCt6eMpP/
	 EKDLUHWNRqU5eFgntf5Sr+uwMCtO/fze6murLl4lfH//9frblPCg+B2dJBqpVCotuyV1o
	 ZKCwP+uLl+NsVl6CoT15UylPpgKqhNUaGWvXKcVovgq7K6GzXVUoKzMsAIWsGYs7HeRK+
	 xWo+9lIfotymPxnRGDq2DA5sAMQj3wJheqvbN7Gc0OIPeoM4TZq/OjiXGKxcZsbvB/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647670;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X1MSEG8JkhAzozWD6SVH4nWHZP5fn3X46iyGSVqLPQs=;
	b=ZxfEnQfEa71+TZnCvgh/9xRvmcgZI1P6Vi8Dqd1H9v5sobBEdyYbAEEWLHoQPdrudehq
	 P0oiuGwhAB5caUZw6MI9kRwYV3t1vaFEG4XsHWA9ZXb7uEDbViuMzZMbajLKAi+qwh9ue
	 iWBHg8JsLIZ2T377Qb0i9lQdafszNq+1qFf2wo0syyLjoPi2Xyb+PsACXGxdFUx+2EKnD
	 WDU9WNBDmtJaK9fSB/Q66e987LOrckUpLCh7bYAl0EFNetKJH7HyE0XcBQhSgP5oDapg/
	 Du42k8izuAV8C0XZdrHg7WPTEZyKoszBGgSKQthYCe0qQcwfOaYwUoQokfpxS51+M6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOwklNQQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wgjv2Ti9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A133606A324
	for <phone-devel@vger.kernel.org>; Mon,  7 Dec 2026 12:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A133606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOwklNQQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wgjv2Ti9
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ9qQ4162287
	for <phone-devel@vger.kernel.org>; Mon, 7 Dec 2026 12:47:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X1MSEG8JkhAzozWD6SVH4nWHZP5fn3X46iyGSVqLPQs=; b=YOwklNQQiB+n0S2j
	wYGGpaxLASW0WD2yzleQS//QPKaztTFTQ6YERH4YOnL4YCKc6DpS7zeQRDcjsLMC
	+ReMZr+noI1c9Ht989QeS4Efx1r+S/aCJXP7hOt3ZFNFl76LbkRCNfnwZH6xwee9
	XvmNdN/OTsUUjQsFyTE0MQl4CSD/QT/9hUTJoS+NtmLMmYf+2P2QeaNNfkSiP3io
	X58Y/hrhemBL2SJk3FNFytgYckIoEfawDZ+yt+imfaS22G0tTH+WDpA9i7eZsKMu
	broWVC8oGrhDsIXArxH8+eMksOOIxNsCjtWDAPxO43yz0/vdUq9URZaTKED9uVIN
	H934nw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt0p7m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 07 Dec 2026 12:47:41 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53635fe2335so5238531cf.3
        for <phone-devel@vger.kernel.org>; Mon, 07 Dec 2026 04:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647661; x=1797252461; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1MSEG8JkhAzozWD6SVH4nWHZP5fn3X46iyGSVqLPQs=;
        b=Wgjv2Ti98AvO3rX03Gdz8Ekmr6rMStbOxskG3vEoqlXf4paw0PXfuIGG0SmJxGUuTR
         LouVJOzv3cPqEdQOKadJZjFU65DYiPclieWHrIMALANnFR+FK8ncpQp7OQdH3en+CCYX
         XdmyVljLE/Cdtiqi5LjprKfvpHrJPtlZ1KxCVgjlA6szGKhjlwe90pf7MIDtT3T6T+Zu
         yF2XZMr8dS0t/9RI2FjJVmf3YyInirktpgQxFSPsDiM4BMMjPyC2bWx6ctsdEnxQqta9
         e1np3wFwD9EGiD2v/RWKC0heqbwBCuayFs3xRimaVFzn7mBdWrNOoAKUxnhSQ0dmO0S3
         1r8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647661; x=1797252461;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1MSEG8JkhAzozWD6SVH4nWHZP5fn3X46iyGSVqLPQs=;
        b=yvalaDbWbySItFKOmT4Gp+SvXbZZyHEj5h6JULu0h33PiLhXPpB+4RsjTURgS7HTgK
         8OY8R75AsvxOnipCNyI5iuzxsWepG6R0C8bOrb2ZWkhQQTqfihtb4vEiJSh8QCvm+Vmw
         HbXwnaaFfJ6Uv16agV6vfUmpQFJDuLnPocY6l6ingiq2WSsxixx6EKu+JIKkBQ4G2GY0
         TUeJZtZy1a6kkSmHZr1mwwVr9+jg97XZIN/XDWV/cqrPy/0FvcIM8uQpm9CGFSGOajkG
         +OAPFhlrWQ843UzDweOyrwsNu6QWbaTwkRiZWhtc6AJLE/+lmpHtjvmK0MJWW6uxtqtW
         uhlw==
X-Forwarded-Encrypted: i=1; AL+hErGlXUWxUPpBErd1wPpSUqyBfg5paFkq8C9JR9v3UFG0DRsiBS5naacPaPyBjqNgbQFngIc4xUerRkZfFQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Iua5kKBfzkORYHkvbUXYnHITk4ldFQsVWBbPM7+W3guKR4SoU
	z6tl5mZOkzJcMaTo40cAKru+Z3rYzKNEBmvNTTtVZi2kOp2AlNC1ngmPo73IRLdC7Sp8pMwgFD9
	oChuZptvsf+FGCOiny93H4QeyG7WS1jopxPtBlSHo8y1k9AJYFaIW41QC2UN7YPM+uQ==
X-Gm-Gg: AZFdTZfJASVkD0fmRaqh1fjcGNcYlnz/1YGr87EVBgLwWNhA7gMsh7NO+OuPuKRCwoP
	SsGYX4A8fguVFOH/9NXal5kgG8be5jB9p9obCt2bI87Bl1OC8gF3q21odqvGsTslid7y4EDU8Zk
	M628+ybvnhyd9puzorDXt93m86Xz9u4sigbLlL9OFuUmIEUjeafBPQSJPBxTIxzGu7Xn1+wWvq/
	BP025UxBC6Zq6fguw5KcpX8CWeNFmQO1V1rAMInG0fAyTWDS0RwYnOOjQ2sUTs2eGxX+xUzNsHS
	glObF6Eak+0gU0hTPzYpiuQucbqa5C+3Bd9TW/BV8eo1AvTsM3qJ1hwSZsb04jcSmx0gNqA3X5B
	0f8eYwFgtEJjZjhE3a5HuRBw55G/uENacZxTYQEEn9CPExL8bPhFsIha/eT33sYU2LwuzIQ==
X-Received: by 2002:ac8:45d4:0:b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e464b4e3cmr124350111cf.5.1796647661054;
        Mon, 07 Dec 2026 04:47:41 -0800 (PST)
X-Received: by 2002:ac8:45d4:0:b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e464b4e3cmr124349831cf.5.1796647660617;
        Mon, 07 Dec 2026 04:47:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb4461sm3349013a12.3.2026.12.07.04.47.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:47:39 -0800 (PST)
Message-ID: <ee0cf0f4-0bb8-4b8b-8098-2ef909b85e01@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:47:37 +0100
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
Subject: Re: [PATCH v5 04/11] soc: qcom: ubwc: Add config for Molokai
To: venkat.yadlapati@yahoo.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-4-144801dfad7f@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128-molokai-soc-v5-4-144801dfad7f@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX4tUx8DAt2YCO
 yYKdci5CyoJ3QHjztMyJyLLLmCBJn8BetDxqFtIgkfBre8vyOrm7aS7jSStWmnWRcqH1tnqLp03
 MxWm+xtSTdCm/eH/LvBGw1DhDg9I1EA=
X-Proofpoint-GUID: ESIyBVvHKp2wiBUmanXPz7Qv2ZyfxyK6
X-Proofpoint-ORIG-GUID: ESIyBVvHKp2wiBUmanXPz7Qv2ZyfxyK6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXzJPEtN2I4c/4
 vEpKbwc0U5ReF6wfpjkRY8rDXO5fKeQWMJiWJgw9RyRkScYeKDCNXHZ3abHonm/00L0JzQPYU1m
 znIH4mDXDjXvQtaoJsbzC051GzXgodgdhtAvjv9ML6cotCTnNasRfecal0RrKV4b/ub0hcaUq5q
 NdbOYUnB0XJ4fv1ZDQ66FlMJcIfqMA/k29JalTaPTCg0QgzaNiLXkL/06boo+jNUYIT1q41mA3+
 KdfMvWD++eKsOIJcKK0Bm1ho3X/++PRJuYs2ozNS1PcCnUZZwBJ6hU3IFSNttuGr/nFeY8og17i
 LG4GsMl4aOFSa+7PIUjaXHX5CkwAfu0/COAY/8uEzeiSszKs2h+mTJBiiJ9VuTTq4EMQK9fL+iC
 cusAq1S6iuVl+gs7KuQzDQztrqfKpiyry+dhRP6DM+yyECekyLacZ4BW7hYYEQbNQK/Tkpe1Txy
 aX8g/B1yGDJPIV4FhCQ==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16aaed cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=LMVXKorAoj-YyckZlecA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 7:39 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Molokai (SM8845) uses UBWC 6.0 with a highest bank bit of 16, like
> Kaanapali. Without an entry, the display subsystem fails to probe on
> Molokai based devices.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
