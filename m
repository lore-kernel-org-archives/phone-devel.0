Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986840;
	b=coOfUyw0bnpkI01Wj0N9iYlz2RxE5LNfeOi+xC53l04efBwvq8Wot8XJnMTcNfHWfHNE
	 vJcBXyDy3fc/Esa6qlVHhFtPb+T68uWzyWqybL3TRYU58VCEqPIQViSi4K6kcnptubVDf
	 zcMw4GcZTyQFc5bleimS2aVXYu9o6qFA791cujedb4p+IZ4+E055RE8+fUoro00aRWPuH
	 CNVRLlk9obE3L+kd4hiby/Biqa3/rEEzLV8mlESTU3jpLkX2p9kgFic4d5SwBC9+QQi9/
	 bP1K7z7z5Q2shVnoCWNEVjSHLUGGrukvRXbS7UW8t7VUwtrl2RJ7HTovFA0PY2Hg1Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=usp7v9xv+NMO8oGHENcNAtRSjCknb+hYB69ifF15l2w=;
	b=IvNawsusWLFxRNLau78t541vpyK89gkddjYprJM/NcHbKa3xSz3Raj9qiDL+cnxCApY0
	 AUccDruuLllEnhUp5+J2mDrHCfkcwWRmyqRTVJ/3H4crba9F666W/mAjsjbpLjMHjY8Jr
	 vcLl4wHyv46ww6GWyeJ8/OrOlI+5yoyQQnUbdXW1ZSkZuoPtOoMI6cSScKOrCQ7J6rXNA
	 p5pNdHC4Z4P+ig+5SvpH054SfvUb8/wbPkxs087tGK6Yu9uwq3/KLJYK/K084OU4kUpxX
	 vJkpwyVSRYzQhPBEabnUKzyqPyEJtIm5Dxbrct5Q2SKkbm+xSblGwV+y27xLO3h+gfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oU1ygjuY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OJyjAPLF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537C7606A31D
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 11:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 537C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oU1ygjuY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OJyjAPLF
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p624130765
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 11:00:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	usp7v9xv+NMO8oGHENcNAtRSjCknb+hYB69ifF15l2w=; b=oU1ygjuYHCuNO2yp
	ACMrZAAWpSObetYzcWrpRvNtVBt0Ektoo314IIEIRiTx0RVtFodnUkD9ltXhFZlj
	rxfctHie8T7VGL05eXHbIKAfD9zE4nabLLILcW46EaJ7sXiQOtWppy+llOWyTgLN
	ppwIM9tMl01ZdhtUhUbkIaOINOOIMmkaeoGDmpVHyHf9WHS3B2Z8/k3W74cuqdw/
	7Hk0WYwu4GavT19H6JWyQsVAyH6GyMRC248ZKQpSRYomjJ6G2WL2Qx8TDhw3OB9o
	5KWrIUY7o7GLFUr3XF/bU1EE4EtzuhjWLnGDNZTJF394gmHlTBC1jOqUy7IbvRs/
	6STB/g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8h054-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 11:00:39 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55c4997063aso1381721cf.2
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986839; x=1797591639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=usp7v9xv+NMO8oGHENcNAtRSjCknb+hYB69ifF15l2w=;
        b=OJyjAPLFvZhYRXKESVNX5Jq00uYII4E496l2I4vD+/IAMPscthahcRoNwjzKitzibJ
         YWhwcDQ5ywnP4bp0OZxnbN5dR4EEmm6dzsc5M4fqcq2C8f8MRFY+8tgR5oIxF7DIe6C0
         9bSYClrBnkw8S+V8jt4yaWsyavza6zNrZlzdgzRv9k+a3mgByCHnqfFYMmDBHcHnVvj2
         cD/cqWnKqT19hU+TQq8efl6+DewFz+EbjBoE2NQ0rXV8vjaHqC4RMJEvfCHzHwonIgJC
         k7lAiAsI68FTrA2Xa5qv1fRMG1HsERS5Ds7qEDXgDUpJUbReosm3VQv1eNO0ObanaNkS
         RLAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986839; x=1797591639;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=usp7v9xv+NMO8oGHENcNAtRSjCknb+hYB69ifF15l2w=;
        b=zVFka/K2vtovUL8sytnmEPEE1/KbShaq2Rb5GpIWtvrG0IcvwUmEgArKeA+hAHY+M8
         /I/SS1S3DlHW1iRM3Uk7nlPsjzBBRwCbt3L3m+m7l/EJu5qyMVUpTJVufwZ4AgeDuZw1
         /0rOu9lzsL7o9ho0Wp1/Xz1zGlaOW7LbvaR6q3x0ZnJn0P4Nr/CB7g0r4qnRHyYUMU/C
         MM5/PIhC+eiGJojPodTuszOhNq13VKERoN0F21xZkS+KQuwpGJJrmIRpQuhkAD+Zzyf5
         Rl7EmZUxBzfFJyxRI65LE+hCXRuVsVX7cmkFr4DGVW/jxNO/w317RdSS6kP9M7i0j4mY
         qkvw==
X-Forwarded-Encrypted: i=1; AL+hErEXXLuzPrUvFChpEPFnbs9kv3UkEMaVJuxvvQmTdKQOkY7Qf/5YOHcNSiioH+csy1DUusiy59Jow+v9zQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9qvSYN/D5T9QE7s49uKwqUd9JARyecY7UforrbbmlghonFF8FY
	KY8hOq5aCajkQLPAT3+43AiFF3w+G43XU+nrZsutPx9asbSCUE89jbHyBg6C6cwbKtyP1jEyDvr
	0WkiTkvQgHzX7IxdgEXNAvUD5M7VU3axsEl264GtcaVzg7/tAIxFAZWSWzEPq730rmg==
X-Gm-Gg: AZFdTZeX9FjGOo9+P6NhKYS8meKsJsZfDeqHbFnLPQ2GOWwB8cB3t28RNOAZADRrzdN
	wJ41j0gj3uOdkXGo0SSnrTzQkONrhkYsodmzyoA5eu86HLFGoeF+P2cvTcTKzkaVdH/Pt1e5x6H
	GxwVFZ5wT9tRJIqImHH9MX/Nl6o3hVeLaDLcUcHYYi/s93pJqKnQt1AC7xlFhIZlEaoMkWn4cBc
	ovj8/LijQy+PKrElRVeBpgHRDdnYZPHwlKRhNQSo59EEVPYkKSSm2WnTXpKdgT6AgR1D4EQDwMD
	zdnWQjUu15RlNCs/jwF39Vjq3YjHfZAgVho60xTssgACAdSjh+IYJactVCPkHLo4V3lRgAdFmja
	rsOBWlDFGo9F75xTOWdGCD0LVFxyzP+wfNjs1pEcYjYN/WlBvPo7T+83VUHbDVxKocSPXggE=
X-Received: by 2002:ac8:5157:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e9921e7fdmr38497281cf.4.1796986837688;
        Fri, 11 Dec 2026 03:00:37 -0800 (PST)
X-Received: by 2002:ac8:5157:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e9921e7fdmr38495981cf.4.1796986836435;
        Fri, 11 Dec 2026 03:00:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d095085fsm68332466b.23.2026.12.11.03.00.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:00:35 -0800 (PST)
Message-ID: <834e2091-2e06-4ffa-8b52-7d9b06f00e88@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:00:32 +0100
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
Subject: Re: [PATCH 5/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Rename the
 VPH_PWR regulator node
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-5-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-5-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX5YE5fSmha1EY
 DQMCweQcIo0oqJiCZnBeoX951sYHZF5XNGQeLHge2Go0/+kb8hDhB3Ux6FRgu8B4CVL6cOlvzlB
 s60uUg0vmX3DmQJkPS7XVuXkfz5I9oMcGbywGK6KyeHcwmFxjllst+g8W4Xrjfx69vFeBdPWKNa
 zwwRHJWz01031ffpvxF0O4vGp76kO9R7eSWBrHl6pGPBLc93KE7Gx1oe9AhDtu67YpayFkTissQ
 Jt2J0/49OisioO+U5n++qQ+rP3pfDq+iqBf4nhymPBNElKxZ0x8IDxjPg/fqkOKO+eAeXD2i4tk
 W9PCbNV3V10UT9SgMu06PWDqwuNOKGJqPhDj6W023lL69WI1UVWJIPdl77QqCYDB/NYrjnJH4hz
 llWkzGURTPqr9Vg+MOMQJ1TtB2lStYim6yGMeox5Xxk6QhQACRii+gHXRRf+qbP6Zw84xYx8Rlg
 +X/dhJ5oG/sfFYqPJMQ==
X-Proofpoint-ORIG-GUID: R2C1vqTHgzXpsksHYVAZcLWvb09LfI5r
X-Proofpoint-GUID: R2C1vqTHgzXpsksHYVAZcLWvb09LfI5r
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bd7d7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=Nt1mlb-hO7KH4zEZgDYA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXxN2bxQD32stD
 BFQpqnG78b2HIWtjFnWOQJCNfWg4fD8kfTLz69ILzn7qjK280872xkzFtBKs+okO+KIWfkTLUoD
 frUcuU7yJSu9GB4Zn8WWOxqHrU8aZCE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> Fixed regulator nodes are named regulator-*: rename vph-pwr-regulator
> and move it into place. Also drop a comment that asks for the splash
> memory region to be named "splash_region", which its node name is not
> and does not need to be.

The "also" suggests it's not right to couple these..

Konrad
