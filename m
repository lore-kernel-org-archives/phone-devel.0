Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245911;
	b=lEA0N4JdnwlLG6WqQy14vDPBtcwXFZwykK/gMwz96cQ1GiK4dIffzATdV0ZJzXvgX0+3
	 JEi/zBgI/XIIIzz4v38s4hreVG6WrsbxXbD2Hrn3ErW3cBg9hTWThZqEHlifSu3r4UKcI
	 JrLjz7d7+in2Gz8dMnEGBJrAUo3aC/JeFSDfdng3sFEYMA5X0cyM3Z+v0D+XfwOaqXXy/
	 jYCJZlB8Rp48e5/eqBHy00Fhg1VshnURdaCADVRZQj+0pCxXp5MWqfb9GuFodJ4Peyo+5
	 KxU8c2JZtwv1aj44k84gG6YeknLRqehLWh85gOiWw/EAr9BuBqSnE3pqDHhvfj2D2Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245911;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=;
	b=xCfLqu5svSe3Sc1bBFzOhSMv2ybQmwusdFhL2Mofychtvz7tLxc5diuMLYnSm5Q2OJkG
	 6SPiK5YfwcfZ1PNaI8y6Dsx228fM0herSwB3F4FaH46KEuagRcVR6xfZ2LnEIYS83xRog
	 9YDxUqns5wXoqxb5JQyjWZj9Gm8YBPM+SmaZLoOtwE/bMhD8K2+m4o+aGBmJPpdJf6CDP
	 L3PC3C0BikxATpzRoiAgAMKmxP1/XKi2aSlxtoZip/LgBnBWoe47bSXkeiWR1MOYnLCXm
	 sfvyVnnatF2Ntwq4dRGf4yDedJiM0xa22XkmPuGLDKV7eI8sBphe5+bO6Xv06DMIqew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXX+rHV7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hX9BpnjM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2737606A327
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 10:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2737606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXX+rHV7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hX9BpnjM
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh8bh3848875
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 10:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=; b=FXX+rHV7s4pLVcJK
	dxmEY3qUc1XZZqHAW0ncMsUnHRHIP3eF6YESQNG1LUsaRgNBDNS9JiAhTePbL/rI
	rmxNsncjyKT6yB5+ib7ugNJ6CFOi76pAzRfXXvuX7DmjmMJdTLfEowxeYpVUIB9k
	IOSt6PLWL9yvInpvfXHb9FSNT1mx/08Ih2/nHR92KudYVKEdSfCXVsXOYKUjTOyl
	Umb4H7BY80BpjsIxXURIJROgenrtx9zaju0aIi1RrIxQBs6BZIszUkuTegXXjd8+
	CGkcONNd2cRAzqbCoFIyELXFSw8kWGHCZw+R6F6VpYidPumywbY8rN6AFVrHIQRn
	aAQgFA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcg56j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 10:58:29 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55f1db45e22so2156111cf.2
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 02:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245909; x=1797850709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=;
        b=hX9BpnjM53w0WzjFSnz83zKGuQbH822A9YXTgXGO0JF3tX+aKSy97bFwVSOebAGo9p
         t0/VTdNfB1wY8QjrZsPGc4G+pQm8BzNYVbr71V9nWvjAbXDUAmZ4QJPxc533HukvxkLB
         KFxhyUA3uKP0DT/3HwPq7D7gzijqlSjKJ8zJcUPTRf7+MfYUzEWFFbu+SsH0qikKb1n+
         0Q6RXc7AbbwllgIkSaOiN4m4LLgB4Vt8jRRYW1XCCwoFED1Hm1Z4aq1AiE+SgkkN+pNa
         +/aHCmp/eZdBovGsMR5CGmxsSem0WAWtgZ+ivGY2s6C70bzER0+hbNYR3Pdjzquxg6v9
         Tigg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245909; x=1797850709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=;
        b=nkE7P/zXESahW9fB4qffkJSviDKNnJxwBjlu6Zu5T0PlYeE1B3OHkFkIjjuOji29Qp
         pWgzqPStLha05R2oivIsnYawFvqU2BOqwCuEfveA724wTohp2w783kH4XUxRLAoWUE12
         rNxVfBfrShVty+sDSzaWMa0Xe4gFeFq0pH6W9l/PekZqLZS3s157m9wCYfv0J7Pq0b+k
         uXc6PCBzZyUTr0uRQK3bYt7mztRRTSDYThU9SlCY8bQZJ4jzSG5EHh4bPoVt2QiTs3LG
         IppiWE/ZbSjCPWy+rQ7A92Bjk1HTPpCL8Soh1soQ9jnBkQXnfseDq53fvKYyka3yCdUh
         G40A==
X-Forwarded-Encrypted: i=1; AL+hErFHT4SUg8cHJCCNegMncpXGANyS3qH5x29ITlbqczDP+obbBD5qlmxtsSr8GRt5dsZJ+kPS8qn9hnsTdg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9V7v2JdboWmU2WQ02Gi+GFqJ8UjBtJXrQyIToYek19My5tyuVn
	o+nz3BVXhiFLAuThgfWufHC2MM1OSYCn0T4pz531Y0VAJPFFC45ym6sKNcHpym8hHKs8ZMgX1tC
	U1ztmogNwj3SQWlxsnjbzEDlkusSSlkxvNINJATA2RKOKD8252m8G7ZChmLKHmpqJoQ==
X-Gm-Gg: AZFdTZd5QPVowQwB5OUPxMCKdhmLyhFjXx7LSCu37jLWy21juXsqNi8ei3t1/oK5MIU
	ew4uL5+zYwdkMFVg8W6ozUb5UKmfJYJAf3OwYbLfb43UaPVK4wWQBKb9IZJO951zOuTUUD+s1n0
	L+zYa3HXGfqwTO+xVB7KPNieUnpFWJbkp1lX+3cqLwk9oGqX7bbs3jQp56NfSEv/i7ig8erX2Ia
	0K4+tE/69loF70DsszxsWel/JUVW2E7GjYcBx6kDsf6HYitgKBPu2dN1/GEolOL7MB2jAD9O8QO
	oLX5UpH8vPnLjDlWbwh/lQEnwH5uOhFcrFvvotBOnGzxPoBRbOozIgIEFdPBuZjqV0Vj/lP5o8C
	wAaFfS9i/Lbd7O2zMPlyKpXctev3CBmeYRuj8eTGvcct29XJB2CwgHHbox0nYKNhAX717yd0=
X-Received: by 2002:ac8:47d7:0:b0:55f:5a27:cf07 with SMTP id d75a77b69052e-55f5a27d000mr89162211cf.1.1797245908866;
        Mon, 14 Dec 2026 02:58:28 -0800 (PST)
X-Received: by 2002:ac8:47d7:0:b0:55f:5a27:cf07 with SMTP id d75a77b69052e-55f5a27d000mr89161911cf.1.1797245908464;
        Mon, 14 Dec 2026 02:58:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017892b7sm163687766b.20.2026.12.14.02.58.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:58:27 -0800 (PST)
Message-ID: <71d90d6a-3f30-4ab3-863b-47fea07fd536@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:58:24 +0100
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
Subject: Re: [PATCH v4 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephen Boyd <swboyd@chromium.org>, Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        stable@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
 <20261211-sm7125-samsung-remoteprocs-v4-7-6373edc3cf60@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-7-6373edc3cf60@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: E02m20Gz6zgU3fmaRflBvIjixREwDA9j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX2RBi7Skyf5K7
 PWKELsbGjzrypEh5MooH2KPt+XOVsIg7d87NeJrU506ZrLLVoFt4r+A1dHiI+RaRsSwSajts3QD
 6oKXcFg46LnOr7mpfy2oGRIg+jfgfrjLEKjOoDBfwKJ9gpccGxRz3mp8cKTJulZ2lMDykQDUM7O
 HARDKmichUZuXp+vLZHzDZe7MavYOFTgz/+Z8f9ZDwqq2IfzwK/hqA8uhlpNN1DOoGfHPnVIUWJ
 T658VLu1xAmxFuJkzmygts9wXrhkKQ6rYSDQ6Dj+AAaVf5KIC3GSPQhNvC3wF3sze0y2xNibPxi
 PsPo9vpiIAa1oVWW6Qt271ykk9C+E/yR9RS2+gy9fGsYK8DSIcJbORcn9NPCFTfzxuCqcJadX8q
 8sL7mob/doPqEL00EnERICMtc6NwswLB5r/S2yzcQka/UgHa+nAETAZ4ytcMsiwt4EgkuMCAjtD
 9Z3/54nQ3+WukuTl2vg==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fcbd5 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=YzURGcWesGG-5-xJePcA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: E02m20Gz6zgU3fmaRflBvIjixREwDA9j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX93Up5GaouFgo
 1dFnzKVZPdD+m5wpEUfeHG+3/g44Ej01bNXTTlija7zuiSfXb7wTpWuMcTlHqwmPWx3Qwxi7HYC
 nz7FtN79csL9hGFcl+zcYM4fZIvOB6w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140043

On 12/11/26 5:48 PM, Erikas Bitovtas wrote:
> Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
> for Samsung Galaxy A52 and A72, and list firmwares needed for them.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
