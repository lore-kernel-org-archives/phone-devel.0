Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326603;
	b=3zHKSmh/gpGx02QXWjAtqp5C4OBJDZlhHChasdLOOguFkWgmoXruBmZZiNIOSirs/dJr
	 p/BDbiw6oVAxnNUqPZU7EOIu0kUQ0xxPBdH+Hb0vAmRUZjU3Q8dhA6MFaSYglsa9IBoZK
	 4wa5iwDSU8AyTU6I/tQgNxbZHvyUoXAC1aGMPizJ9h94kIM1hvKUQAuMx2IR87PM+0rX3
	 BZnnJkFAY1d6i0k9SxNzq0QvjhgzR2xRdlGa1COPrjFbtQagOFoGF7cPdQ/d9l6GjQRzU
	 nOI3+PQ/8z2lzxWlH4t1e6aYtPRdrudfTTz3MuHZDYVOnFBtViqDhwXVbhGi73go8yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
	b=dDuUfXSO4SkknqQUMm8QsMdteZckBzvGghVOsxBQtexM0mpfXnx1rUHAyCi3NLV2rxWF
	 sE1Ca5R0KAkkqmzmUm0a95tqzKhBtSlXV5VaIsNNTjxUbWyt2Al8XvsXdr3frF3WzJEhe
	 7eXRHC9AZSZqGUzqdT0VnJgeF3WAJPeGXX3pWqzgoha0ufnWT2L0nCpZoUAMmLMlJRBmy
	 McQTvmarpJhEjuDI+zeHuDSh/OotrLhOFJmRv9E3exByuv0q1WJly3/LEbbvHHQwNYDBy
	 T3bwTbGsoVv0Gj65F0fB6JgSjxSGs7s/Dtg3NtrEurw2kNdqGRCeFk4Rr3HErAXWG+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGpKj+lo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Hv/pub8L";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD53606A31D
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BD53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGpKj+lo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hv/pub8L
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9ARI43215753
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:23:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=; b=KGpKj+loEElJQSeD
	W0WyPJ6UK/kc3/KSy1Xd0IgY7HV+5L4NN6D8bkdk7CgY4e/06Pwri8kWZdLL0/2W
	PO1nEwrEdlKBi1wnxGGK0KRGAzMOGb0+i1BUmmJIpi9imonZmnhCre8QglySjfR7
	YGc/zxqimMFuse/67bGskhaq1X4KDyHfVY7pCKe9VcGCF/x5YU4tbZfS5kmbXAM6
	l3sQkpYw4A7IyIM84ciMH+wrItXICw9NdhePv/s5Q2i3mffIwq7TeG5mO20h4h92
	qLiwlisD3Y+uPYerI8KBTuCW9/hQ6dRdqqr6EgYPY6hydQikRWr1eb4TgFFzV1p2
	R/AUfQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gteda-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:23:21 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eafd730b4so670021cf.3
        for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 01:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326601; x=1797931401; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
        b=Hv/pub8LVTAkKq7D7F74B7J5FSbIM8ZWNmiWzIs/xJwUlSgw66GMJBRdbRSZc4uFKu
         Bb1cqFyLOCM0Lqc8Vxgk+RRCNvvCN/Yq7SLVEEm8T0pu1RPU8uN5i9D8s1VDkC97U8Mv
         W1a4PST3i1X4yjkVxKfSC7ZahZbFWE8pktHMYmq3yMKPdtchW7lrSemzbktna1F22zRz
         UpnqvVGN+oHLKXpxE+JlJQXYIqMM8N4VuqPPzYiVqhR7Ooat/gQErKv9jq+ptmPtNalY
         VEAle3wGASG6aEDa4DugCwHIL2iLppuefurMHjaH6JD3EHpUyoHX02MfqhPxUKAY1caw
         44hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326601; x=1797931401;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
        b=utiai9ZCYg/6dSBtFVglR1tE6s/4r+GHYhK90ZwsiAqFMpTjNMDdydBgh1KLD4Ey17
         WNQl4hw/ete4+XulBK8HSLmW/uu4l4DJUKJJaxCKOZxy69wLf0/U1PdAQhKd4OvKKwtB
         dt4jDni6RMuTzJcdJwzaw30b5IxvRO8mgd2Xj9jLW+7WYBLcxBhQ7bUSqohpXCV2rqza
         /rMIyFoXWPPcBe7/G/oLbE1T+ncyyxIn9m86FWENnGiI51xDYlkUj4gy6KuvHyZctz5K
         XIWvAOo610CkqUubXII2yJMn0RNSuK1DC+OY3ya9UQftzKy1TPzSozdJyb/s7yv5ylyh
         954Q==
X-Forwarded-Encrypted: i=1; AL+hErEyv1bx4Y2oVqlJOtngJeJNC23z8gIbtQaOy9uyF3jdMJhICpejl31UmQQl0WZ8jeFYZQKPGs/Sa2gneQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+/YNqJbQwmvNm4Ddj0abTMK/jOxcC9pVjDfvJ6qSeGVK5ykdi0
	H+k9VNpdQyXhta02iEHdIB6Dq6CxVylyg2+0eyGZMJQhsgYgniBGuynPY97aalA85rrnfu2lEIH
	rJT0xxQB2KNPH9gD2ham4w9uvZnJStzVFjWc/B99+fcvg+32NDXo08AlK0G7u9fypgA==
X-Gm-Gg: AZFdTZeKe3t2lucl5pYdkPkox6wIw+5d1/m9FccwmN9DZ2MiY1PbI3q/PlKy8vbY2Xc
	+aRziyu7HeF9TpBF67qOULwOWGSgejLQ1qoKum/fYb6UZ7gDDd4BVkCcLYdMLi3nayf4aYZxnaX
	7ZTD06eNgTeVraIm4hpDpE6zrhTT718fa5lISZJM+fBZc0eE5/UYpxYtmMl+2yp4qMRTP+x6prw
	lChHF/87RELjvGQxxuObXCnGONDfOQ07Kev9q2Ujf4qUHUHdHvmO6EGmvpiEdHpdSNDsspytpQM
	JN9mvHpwYN1Go6J9FdGLDgkEdhWq9RG73Uz11MKA056MhSfYKQKYfthDLpqgVNO8EU9tqg82PoW
	vJlMoj6fva1QmWlgQhHPjuI+zTo8CTKWBi3zzcOnPMQEH8WRdBy/1TXysaYB5pNP+deFGuXE=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30376141cf.5.1797326600766;
        Tue, 15 Dec 2026 01:23:20 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30375781cf.5.1797326600227;
        Tue, 15 Dec 2026 01:23:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892d14sm36801866b.55.2026.12.15.01.23.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:23:19 -0800 (PST)
Message-ID: <f955a731-45e4-4bb8-8fb3-2ec5b04e676a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:23:17 +0100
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
Subject: Re: [PATCH 06/10] arm64: dts: qcom: sdm845-xiaomi-beryllium: Enable
 fuel gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-6-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-6-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX8/5guInwIIIa
 Quh+xz1LNo6vygdhfpo8cYtqYjt0rtlImozpQb4J4vBJetbGkTjZoI1oXRMuW+4Y2McWZLorJM+
 EhwV6L/YPr+w9x2g7XmFU0ywkmelwTA=
X-Proofpoint-ORIG-GUID: BxbuUtvybiAW8PzSTe3aY28epaAnqbMJ
X-Proofpoint-GUID: BxbuUtvybiAW8PzSTe3aY28epaAnqbMJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX8DHkiM/0G67B
 UQuEbCdDQE5EQMvitVclwPrCW++qvU+dGS3EZoEt5cAUR4vJwovPMnSDWdDx7Zl3GeSUxH8Gy7x
 G2HPXBjvnfFn5iAqA9fEunQKNyn44z301vZCMC4+kB1f0q1OkWE7Hh+RyeXH5uemvm+yHrb2CvX
 FFQIAqvyLmHVmDJL9rPbv4YulUxsVf2JsSL+O16SjepUDlIvwy/CChuLvmm6fvi7AK7fa1DS1Z2
 BvHwX1qfccOizFyRHx7ZrEekzkJORhMsjKDMbAB6d+nVZe4aiJyfci8rkgkjhfoPAuaHUYqMvHs
 DpgDf8of9pdRPa8E9Ptcvy1PNTgk7nmcstw3NwFfoErmdCiQZwU9fyQsAsqPkT5ixEGUKq0qPz7
 yMcvqTgSGUw2S9nqQVc0OxtcQQqFKIds1ZpAcjGVPAhg/b12id92z4pvEG0UKgZ04ulLfx9oY18
 zjQHSoXuXMEBuy1ZNnQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b210709 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=69U_lPUpYA5-crLnOr4A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on Xiaomi Pocophone F1 (beryllium),
> configure parallel SMB current sensing, and populate charge termination
> current and JEITA temperature ranges in the simple-battery node.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
