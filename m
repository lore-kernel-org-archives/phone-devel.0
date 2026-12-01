Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135904;
	b=XwyN2d2LtUY7HvzGWJKipPQzD+W1gdw2G1bIfxqCOm/gSjZHSjDp/r0ojlFBouumUW/t
	 0rm60fzHiWPvJb3CdkCrDp6MeU50uVL/wuIw6G4Dv6e/wZo7J7ovIgi6buSnOoVupuh7s
	 3wiC7OSxiJjBx8QfhJN4XLD3FoVJKUWNcH8dD4xUtxZ+8yx7amk3sFbubIANpXP8Mbv87
	 CoFzlYvQDkyPNQyAzzisFKZvq31ehH21x/CSZcqq3FD6BptiZxH/ZORokNtwRJhdI037x
	 h6Eo+DMpekonfiejxmW1h8bAHXOzLra6q4Rh0cm9Hlld/padphv4AerlWHK/qi/G0pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uTTP5igPD7NBIGvqmev/f9Oyf7XNfej/2bKEg7cGT1I=;
	b=NBP8EMBis2IrMNYIBzNlnASXMdF8BfBR3agniD8YkJGMWAmHkMlepuIjVc1BtMYTodVQ
	 DwIyZmRJkKRK21Cvps7/XbNH7GtWZYpHP9bjuhjWR5tegETHbddSSJfmnVF3W9y8v2yo8
	 h4vSUDbkt0wagwA8snBQqu7QiB4CnzvsEKPWFR3LnzMEespjl2oyQAIE7Xn7KrhvQew5T
	 XdUfCm6u+tbcGx+8XrIpGHytio9lkeFZxdQ95JJ0HbWxSm1GziNtm30QWRssjjyYaN6YD
	 1MJ2JbQlvR2VN8n+XzDIRJx3N3ZiMSIfwazf0gixFXzk6Q5vjXOMPYls6tjQumlMwGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YjA8osEf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZIOZ8pss;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A46606A31A
	for <phone-devel@vger.kernel.org>; Tue,  1 Dec 2026 14:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YjA8osEf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZIOZ8pss
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1jq51301728
	for <phone-devel@vger.kernel.org>; Tue, 1 Dec 2026 14:38:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uTTP5igPD7NBIGvqmev/f9Oyf7XNfej/2bKEg7cGT1I=; b=YjA8osEfkaaOlqmV
	RfkuIYRmuRXQGaCFUbWhrO2uivrDgF4SOluWWNAz1jrLSGBlRnRARzaWrjIScHH5
	jMewUVCSUqFFzGc1d3YvTWenDe3n38d6B9qka1tWkcNkMrvbvU0LkDaUC5gZC0SE
	lhWLe48mLJ7Z3NInHP2O4njdqgWYIMAgbN/yENfqQlEUhKKfAd2UJYrOyvnSq74l
	/FK5YEqluo1h5ygxNgiHJxCX2orZNIyLUB4J5hZl/tgotEVGNhwIrG24gH6EcxKP
	2EolPlOfI3WCtaaA8GWGn7XEbmQnw/8yBLBydTtkZ+3cK0JzZCEzUm8ILwRp4yE2
	ZmpBeg==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa21vw6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 14:38:22 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5734c551a7aso1673344b6e.2
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 06:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796135902; x=1796740702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uTTP5igPD7NBIGvqmev/f9Oyf7XNfej/2bKEg7cGT1I=;
        b=ZIOZ8psss76NKQe8xY7m1SSlQLLBxrK+du1Gm8IefK2axITOjwEinoHtuZ8jxk+iii
         ah8GDEc6O3R/7fwXzhNzHg7t1PyEKyQ9DCFXmXNheBKILsoCErqUE3NEbEQdaMVKvV/W
         BuiM8RTM1HCCi+LyFcYTyYO1y5TlhTOr6Vq4PC0HIktC7LHIdiPgteDg0rjBdZhqKX3l
         xU00oPdpsDTkTwfNBASJ8Hrl3roXY4em3SrKmmJ285JGvrfpL1cyxegUQn/qtbA+idFf
         rxQSmAQsVnlsUJirY0v3kU8j11YlbmVJWwhZL/nEwZP29UolFDzVbhZHt+UihtaOtuvP
         xaCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135902; x=1796740702;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTTP5igPD7NBIGvqmev/f9Oyf7XNfej/2bKEg7cGT1I=;
        b=TEuTurhjQ5ub1Eo7fuYZJ8MrGkwMjcOI1HGQ4gJ/dWB0U5HViGZ+9yD2jccILl+Zcv
         HhrhiF1CxTSqt0YGsVO1xiSjRezfEq7hrq2kYa+Uge2+/If9fe6fM1JcDknbNB1caTBX
         dgn/xw11DpNjzOS++9bTreHMqU+I/kyryvW8ulotPDosGcXQcBMflafWEVpWjatr3+Sn
         ujOLj6ckSAbuIPCF2uS1RlxihBeYWK14XJZcXRwkIU3VJXNQrTmnjO9cbNQ6P1vfUFM9
         1QaJBaXKMFBZardHBhkH5FLAZJXOHa4zC+EatixAdYOn6WE6OZLmPndlAJArM57Y9cai
         L0vg==
X-Forwarded-Encrypted: i=1; AL+hErGe2wehORYxVFyCeYO/KBNUjKj9LZsw97CNjCa5OFoLadcsaC8TAirZKAT78wXEARRKo6hz7qW5fIUsTA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZtUOS9MkwX7C10Eajm4k0KLtYowRIcFvaGHXu0rZ8hAeQdkt+
	hpTShyjVw46lC/ou1b33NcESPhgHnYwl1y8pBQke4PuKDXd0KsquBF5kE6L2OmdwSujWDTQqlB/
	i39Oh50m3NWikGVd8HxU6iZ/DK8wfABz2eylZSWeLZJsxCdqhrSPSrYUN1cohBxlr/Q==
X-Gm-Gg: AZFdTZcLWXjaSFECbM1nfxtnjPFJNxum/MT1/4qkUaAC7mSmwniOFLflGw8uYQAgjw/
	SxSUHMYTJoy5YW5cookr5DsrLesVY4anB4PbmU84RWqooLpz4T/8c5L7UCN4Ru3O0SyIghZ7gLL
	Jw9UbW9CPms9J2MHIgV5P0UDdNruNo85hc+yBQs53aSx7rPbBgBhROQXERB2kJBfzE3wCgfzRui
	ZT2VX8oO9hGK7DJ1iSNZrOTG4ue1NhWTranKRXZwR+ENxuEVH1aeJS4mipQvGAeupAtvm7MwmKj
	iuud4DSw7zRoo8E+pNgoCuNNB2Ff/DTG6OH3biEu4iz6orCev/vprLd4HdnBCeF04i8ESQDMDXp
	7E8eki7PbwaaqoYkAy0ZdMrFSLIW6+H2oKvdLUwX9AXM6GZeZUczEVlAHBxkluoaVKqrp0w==
X-Received: by 2002:a05:6808:1991:b0:4b5:7880:14ef with SMTP id 5614622812f47-57a0bb52760mr55771928b6e.6.1796135901728;
        Tue, 01 Dec 2026 06:38:21 -0800 (PST)
X-Received: by 2002:a05:6808:1991:b0:4b5:7880:14ef with SMTP id 5614622812f47-57a0bb52760mr55771891b6e.6.1796135901311;
        Tue, 01 Dec 2026 06:38:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370cc257sm14579419a12.13.2026.12.01.06.38.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:38:19 -0800 (PST)
Message-ID: <538a0292-2475-4196-9994-91c56c9c4fab@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:38:17 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY &
 CSI*PHYTIMER clocks
To: Luca Weiss <luca.weiss@fairphone.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0edbde cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=0w4e5_f6ADIoa3HIgFEA:9 a=QEXdDO2ut3YA:10
 a=_Y9Zt4tPzoBS9L09Snn2:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: kGmXRhKTZCUBQrnmb37wX7mjQDjTxxu1
X-Proofpoint-ORIG-GUID: kGmXRhKTZCUBQrnmb37wX7mjQDjTxxu1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX9+93yQeXdYZ1
 tiG8IU8MQarV27+FWbPV12xu1qk8soBLARsqKAD4VUMCgOtXqb+xZhrPxUakryl77kE/f0VQAxM
 pUTBaAsPyHblEax/CS8DgW3tQ825SNg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX4jczH+4nWXya
 m4g5hrfwGZu3UBtroFHFkvQcLJT/tJD+M+asp8tkqJ+NyEILTPEZu6UhBtN/Xp/skC52yZXSnn3
 UVVKOswNn35v9tGaKD/XUBmiSm6Gn3nyJkF7LtgqTQ5qg7pwONkbM4Czk+Aj6J20fozWdL/K3tG
 bMFnBkcXiH/i+xPRILljmfnlfPr3F+KMNULgv7b2h3QilGqEOVCOhy2bm6+L6afjTmZyogqOboP
 xRPRd1HDbpSc68r0E3frm+GrtcZO+epc6LrS8EYheSU7kMg30xD7Sh11/Bfdogjqh+/tEBFQ/x1
 dC99t/5oi39Hl+/4ZTGWeS0TkfEgjnheJno4OmkmZ8GmLkNB2IgxV7QPq/h41mFVHhJpqIj6uux
 09Xl87dqokJwffM1y3DITU7gXNoP0XwuyhSUR5+5CPlrpSFbql5RFAzGkCVdoPQqa6ntl8H8Uy7
 5pMZZ4PNk4tAJfpEiOA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058

On 12/1/26 12:09 PM, Luca Weiss wrote:
> While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
> "csiphy0_timer", the CSI PHYs 1-5 have those swapped around.
> 
> Fix this situation by swapping the clocks around to match.
> 
> Found by manual code review. Since in the current camss driver both
> clocks get the same rate set, I don't expect any changes in behavior.
> 
> Fixes: e8560ac937d9 ("arm64: dts: qcom: sm8650: Add CAMSS device tree node")
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
