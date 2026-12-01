Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119702;
	b=bNcb4cFEGuRb25PhzsNZi4UJSuEFXE96KWbzO5Ou0fUI43nyc6NREUolHpqLqcZ89Emg
	 uBO96eFpZ70PvssizRNkXkTFQE4sysgUL+IFFEgb7C7FF2jfBsW7FSRLNvWSO6Cv1Csn2
	 CKmXH9hoi/GwNMUpik+X7oCC3SBpYqpdcLqGdsY5BUjqITkBh3dRtdQDDt3teMTvQ6xpm
	 Zdu/hgSd8dIX1Y8kWaLd0+dBolVIfQqGVUshKSfT4Fa8qGwL3GeZivZ0REWDftU5fdiGL
	 nyS6GeyJ2xfbGBUqkxLAJz6XUImzJklkaYH1AaZu4rK7y8jE+jyVbdvOcQH3A9kKuIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
	b=Tg6vlpIHs64p4RuplDePUvW6aR+0MRK6kPQBxeRzcE6BywUUzrJrbCl8Ehis8v82TIYs
	 HUjbACtbn5MJFaz/o/2KbO+Mhp7jBoA2r8NvN7D89732WyXGska8NvbYzyBFJyng1HvWP
	 uXS8A7yO6gtJ3l62z87sSinbTOmuZvtZMOsXRqOXSuFmQ8ihR0804RKFazZ++smfLDJwS
	 YHUt2X/1b+nb5Lh4hSUl7l4A8de9REpwDc0Jb4dvZ98BWtEvKXCXmsKPpRkYrrbO1ydTO
	 ssFZo7fangjO7ZbWsOjZEX0HHl5DQ68FIGmKrzM7xIjmFxCzTbD5WsShVBeu2+rxdJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVzVCguv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfIyG2yV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C86CE606A320
	for <phone-devel@vger.kernel.org>; Tue,  1 Dec 2026 10:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C86CE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVzVCguv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfIyG2yV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18LSQ23573244
	for <phone-devel@vger.kernel.org>; Tue, 1 Dec 2026 10:08:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=; b=BVzVCguvFCURx19O
	yKDysWg4mF+/Ta54/doQHLNjbGcAm+qKLXAADFVYKisKciEalOfGfBPn5UMJr8Xp
	+02LC3xl9jDrQxwqVxdyOVEq+tyfWEjqTmcFuXNJh2GgvqhSjBpvCseMxLssWR9a
	X+GgkXwdFG9J+W9DtuOhJtZfJ1tbpcP0f0p/mE5k2bZMZiXcraF5oSlvXrw/fOph
	47lm6SPDAfbo47DALsF4KF7tjrufWZlNEslym8J1l3RZ8sdPNuFjuGVuLDiVa4iB
	OCQFThf0uOCApAnTyUvXmjYJW+ngWrG682WzcAER3cMtaK/14K2JR7/sB1Br0yx+
	G3NJCQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng0geg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 10:08:20 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc0e22fe64so522334137.0
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 02:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119700; x=1796724500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
        b=ZfIyG2yVPDl4UkJuSqhhV3j/wsMSC4x/xnyxGIGCY6LjvKq+n1/+xifj5h+2jqBGwB
         Gt+xKivGd1Bgr3bcn3BWk3Hv3H+X/mAKnLS6EIRnjzTbvBVJk5nJJ46J+26FvMsqzvIK
         d/elwDNH5vgQgj9uciTx9NTVbrTz3apehmBJyvdYnDHnTJ/8Xs05ZHBUkUYDAO8q6N1V
         40b1t/rEvEV8gTgTShZJUC37M8UJGtM8G+CWG4RqmNwLHs4qOCtmqSLYPRiJlTDz/ndK
         n7Cix16czYFdwJEbNfCWBMbYsVQ9kt2X3jzOwsbU5ehVyRHdlZZTp/FmSuw2NywpPG9I
         Fbbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119700; x=1796724500;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
        b=VpARhDqvDEw23Xckwfj5blTDNgcYxtbsRogRhdUBE1dCvyMxWA/gSYafSBzllaPcf7
         KobF/qyFtkZk1fbCuXLpaBeVFIdYIHsgCRanq6X4Y5m3ckOVZQRcdyTPyKIBQTuKetdl
         N+eUuIrYvb9zuI7wFkD30XN31ffmDBepuBr+FaWdB9dKnovdM8JZUMviXLAg4DhKeD22
         L75o8TppX74Ctry5HF3dL/OESY1y3kIvE4SWv4goZ5u5rxUNqqBeNgNVVBb0+QEVvuEc
         5ARaz0NdSWspQjiJII2kATQ+FNalcvNDFfskLQb3psSZlz9yqd8rDeRza43NIdsozYqV
         wuCg==
X-Forwarded-Encrypted: i=1; AL+hErFS+fFUGjuTegrPUKTNu8IRZlxaSUJqD6T1v9zDuRRasHCJkqe4S6y3d74D0Tt3IwJ3ADxizXiuUQnePg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ycwwT55Mx496ccxxt3roQp0I+B5q74Bc+gycO9kArxc+8M3+T
	BnoEVO5bKpOrOYPQrAnqJpyYb1vPqitIirH/Qv/oM23KGqtJCgMjAe+5WzZCB9C14jE8lUZTsMC
	Be1UXY9WJqZ5zlsDxsaPh4MP4TtDV1B8ZsP6GIWnpYmdsYZOxRLUj0KB3JYD23DdNKA==
X-Gm-Gg: AZFdTZcPNh89z7UarhW2uKuKfKFXgXBwkNjQ/L8FN252tNpIdBNHd0ZCYVl0DXgYQT4
	Qc4jgCF8V0RFTkElk6nSA7axmWA5FJpxiOfdL4CMv2BbiKpi6/DyOVhq2iy19E9rh3d333EUelS
	CHl1btE3Bj89JyWMD68LN6gJgBAejo1UzxBO0n+B3X916KhTp8GIdn6iDSQDwlbXYRlu1P0/6tp
	9+cWGYEddoQSRqd8AAKzKLjSB9ACR1PtJoYVZVajNs6lpP/7SEO5G1vboDtkVro+zRxGTt609xx
	6H5psR3sGPCj+IbB+vWuzQG5JvA7g9Tn9wbhXRbJFIuKAXgnmRBwlo7zPbDqF8Bmss+3aeAxv1r
	0i66bK4lfYS67gG6cBFUg++nGyxg9X7e83eeEosFXAlkMQx6OwOi45hdRGo2X2YXqncT54Q==
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr28049073e0c.1.1796119699900;
        Tue, 01 Dec 2026 02:08:19 -0800 (PST)
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr28049063e0c.1.1796119699484;
        Tue, 01 Dec 2026 02:08:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc42bbsm1218929066b.61.2026.12.01.02.08.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:08:18 -0800 (PST)
Message-ID: <9cec8dc0-72eb-42c8-8d03-6231b44f2883@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:08:15 +0100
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
Subject: Re: [PATCH v3 5/5] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 battery temperature node
To: Luca Weiss <luca.weiss@fairphone.com>,
        Jonathan Cameron
 <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Laxman Dewangan <ldewangan@nvidia.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Hans de Goede <hansg@kernel.org>, Jens Reidel <adrian@mainlining.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Val Packett <val@packett.cool>,
        Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-iio@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261113-bat-temp-adc-v3-0-743979a8fd90@fairphone.com>
 <20261113-bat-temp-adc-v3-5-743979a8fd90@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-bat-temp-adc-v3-5-743979a8fd90@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: jfeso9oGGgnlaSwHWRdshozvyqUzH5In
X-Proofpoint-GUID: jfeso9oGGgnlaSwHWRdshozvyqUzH5In
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX1KVDy4ykTws5
 uJXfOx+1c/AWoO8jcpii0urMUjN+AGShBjvnROEB7ucGL0c0ldwGN0rYsJO7CYjvS9riUCvISVR
 LsxbOos6jzGGGtZVdVQOx116u+78t01xGbCZykCYgqSyuwtHcufGxXBTCxjbOlnCr5h8Sd/QJ6r
 J4btylnSAHOrJQpJfNYTTAlrDI9AjupNy7qXy4yJ9OjF+oFDKWGo6uP/OsbFHXtgiuRN4Nzz3gC
 c04BrrYUKXpwereG9XFB1AbePU0Mt3ujGmHszxvE1rr1JzYmXVi2TBJl49/oXyv8kQl+YlfzKc0
 mNQOgL3AhGvU9CgSC+Io+BFdNUF64VRT7nDIVeeoKoOYzmqm0UGvBT6WQepQHZZocLYyN2bCBK5
 oMcR4ExhV/C1Qm0VGdrap+1He0M1D8y8cUd6Q5YmmGUa3Xkp/dfakAnO7GiqOEERU9tXO1/L2M5
 T3wB7hW4d56g9QD1o8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX199u8LCofRiH
 qFKJN8A1zBI8OFOY0Jb/uTAmhw0E9faJ4EboS3+TXuGzs9240mjdXj7KtmvLyW5pWNgJSpAgXlY
 mTm1rgFs5V5JU30N/RVaByUnherdHRg=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0e9c95 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=lHOzC1Qmorwl0DmwTLYA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010040

On 11/13/26 4:56 PM, Luca Weiss wrote:
> Add a generic-adc-thermal node to convert the voltage read by the
> battery temperature ADC into degree Celsius using the provided lookup
> table.
> 
> This will later be used as input for the fuel gauge node (QGauge on the
> PM7250B).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
