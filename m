Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980695;
	b=DXAD4rDjaHSSuHrt/uajjWVqTWL8SSbOFdzDVwKUeS8vw5Uo0QqefwynEj6CvWf39o9p
	 46aqI1DcAy6kF9Tx60rwGGZtFDG0d4LHETjfWkYM/KKUQ37Hw63lxvJLRChMd5uXsTcYe
	 T8VsGzDyHoxU7INqrNTBKLt7a1R4hNrDAyL6BiV1j+Zl5KkRcfD7KwNToLXZTqNmQ+/BN
	 fzMQ4UdNLlZqYQ/Ih0ztpXE2Mx5y9zXFOisLIWipA/TTfl7R90jDW+33fR+exPnSMqKXR
	 vO94D2pkJDb1/EM9BryMRWWBNef+lmHa/ILSQFgjWCjPLCrBZd+nq9j6tz6NtNKc4SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980695;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TQ6ScvpC3IhsZRUTAjGTLS04gXjiBnIpiG4osFEp/qg=;
	b=OqvkJJ1axG1kqOH+czgLIIUC9jb0+8SUvC9bDWBnPtRlZL5tywmpzpK13iUzSGUUW5Og
	 jnyttxGAmOsBkgj1xDXSocR/t60z/L5w8b0dt0nZmCmlQ6Jurujxj1Ozp6v/JHO7WjyKo
	 WHc7qwb9uPtTL4MdOJR1TMK9BtdF/GewR0G0+DGlxadBANhqMudxGH9daC8NzLQahYQYR
	 h+Njqmr4CEiEY56e/REQrcn5pfxrawpZ8xmkKUlc3kArN97hTLaUCGYOirPK5cHtXZy88
	 P6vKOB6obEvr4s7JBTf0Q6uMXHnzGtJHY32ScL7ayVXaiUzxAiRxnQAgLBXsWVZjwIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=klB6gXUb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QgfSHtWP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3829606A682
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 09:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3829606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=klB6gXUb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QgfSHtWP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRN83405953
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 09:18:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TQ6ScvpC3IhsZRUTAjGTLS04gXjiBnIpiG4osFEp/qg=; b=klB6gXUbwjWNCR6P
	vE/5cMKU1G06J3/upaoTUwEfclx5B3IstC28WgH+T9dboySTo9HYKF3PBD2fFBfu
	P+TRrunnUL3Ayg/JrUTmp+9Hc8PkgivdG1i91dQ1suhfeUc/6Xkqea/ELlp0AzF/
	CMQBzBURz5nx3IuxqR74xAoqbxOz03tXZOUzEu6QA1EzOMccd/sjQL6Xjs2IheEF
	SHUn/BE3+Y7ZYBFcuhFk8MRdYYAaOQ2XzHj6usAZfoCGEwxPvjoV+hiZYZfVvUCV
	oQ5UMMo4WEj0eJoU9lfz3Hx7iadmXC379iARyHZubW3WA/SA65wG5w/dGn9XdfQK
	9km+9A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb9uye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 09:18:13 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dc507006bso2075131cf.1
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 01:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980692; x=1797585492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TQ6ScvpC3IhsZRUTAjGTLS04gXjiBnIpiG4osFEp/qg=;
        b=QgfSHtWPL90GYlwGLFIE9dQ5wkddNITIehxplOBTBjMOZaItAkqABL6zMQkkTT6ZYt
         ELIHlZ8hqKlQ5Rp0+ZMTc1JprIJZPrLDWtIipW/gw1/7wQdz5KGA6f4OwSI9X/YYXjoL
         +QBS/ETAHg1HEpqTI6ofmBvy+poW13U7IwsPMHLWyqdCZw3abUIk/Quye9lzR0y/Pnf8
         SINq9HJfdHirndbbAaiI9Okne3j+BbcfuTw2DV5/E0MBg5QCC8mHUZM0PkmhMWWi2jYW
         vsNREYIKgS+XadznLE4FWbZzV+ZkzCXU2hUDhwTlFf7YQGu7jDi7eP/PgSLfKSnKUpuA
         6xKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980692; x=1797585492;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TQ6ScvpC3IhsZRUTAjGTLS04gXjiBnIpiG4osFEp/qg=;
        b=zhDjYyLYpYcHC5shi208EGEhRywM0J0QxIiVPGGHFoJJDg8gVFVztZ31s5k3NUsWxS
         MtJ4LckEt2eDS3WCP0qtaZly1B4O3kclfe4IirjPi4SDrAV4RUd0kyh3AtIaOXXIqzfQ
         J1DpKfaYtmH5+tKUq+OFVzODsLAIzl6qXk/iiMCNyyKX2wjDMWfg1jkhoee/Kd3UKs8J
         nOtES8kmMshq9bThr8LCVDRQVRbpRRA9kRsQ2ZG5w/yq9bnU2cF/V9g9TImQ+A0VMeXa
         5rk7lVrq+5P0r+3bBP3ROb5R+R761Hv3P1g+3jrvldymjUjByZgDnjh0vXhzhTF5hU8q
         Mhsw==
X-Forwarded-Encrypted: i=1; AL+hErEauo+adR4qWcUFA117FDjf/6c/q7cIMaJPf2NNy/ic87iysvcvaKNrqDHp4TTi5UYAKSdcH6Gxh4rgHQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9+WmrOgcKL4Ck/bOrgfA1YDqvlKVtiv4rDPzXuuOOkIrxvjZI8
	BdaXYaE9Mrce+7FF1sOh2MPKk/O35xshAL5yvtXgG+dTqIE8kCABb/P9Fb9R5uyx35MnLdfXYa1
	5OBHzBaM0hBGe/jm6fNBzdcCgjXtxPKQhYcFKlV2cUUGl5BAkS2gBb/EcKS+Tl8Pu5g==
X-Gm-Gg: AZFdTZesD++/TL9oTZH7rWW2nAb15omES1Q1AAybEVZAMTdlp3974+JPVFysYvxm+n5
	YEDGQKjnqHKhzAGQHrClQKQm1uMpbjZmB7eyKbTJD/kQRJN5QVq+n+HwIHydHNZl31euJVu8+qp
	ygrSzG1oFEI09mVPzmVp578gWH3pzQupDjL2r61dvI5NNT94pEE7FjgSo/DyM+v+s78AV2VsHce
	dUcYrT/5pFiZZCFiYNaD8XPcN3i3fFynynCuNd5HtBi4nKt5KIjeVDNWgm0YIEqeEogBn/0K0fr
	t5u8Hf5ceVae0nO8ga/ySD6dkKqPU9cc5OhsZhO1/5tPBbxblKl7gZ0IW/hojOVDwQMiDh/P2k6
	6SCXFyxIc1NJG9lXEeCWNrNJD5ehgVnGMeNs4vwqm/zRnFlZL7dkjUT9KVCmPh1OKgiDE6Ds=
X-Received: by 2002:ac8:5693:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e98e68173mr39939371cf.0.1796980692175;
        Fri, 11 Dec 2026 01:18:12 -0800 (PST)
X-Received: by 2002:ac8:5693:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e98e68173mr39939031cf.0.1796980691587;
        Fri, 11 Dec 2026 01:18:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc65e6sm59603566b.72.2026.12.11.01.18.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:18:10 -0800 (PST)
Message-ID: <3c0d60e0-b604-49fe-80df-d9315f768fb7@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:18:08 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: milos-fairphone-fp6: Enable GPU
To: Luca Weiss <luca.weiss@fairphone.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261211-fp6-gpu-v1-1-2059105a9356@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-fp6-gpu-v1-1-2059105a9356@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 9lGLIEPpJP1Sl64Pv1xpmjpKZ2WphDfB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX2TKtnKRRLS/F
 9l+cW8x9xMFEtiUzFgGfZov3ifCbjKZHXSFXq2dYWxabzCrOiPejBk0kbPNYeoG56D57KDpIbM8
 3TNE+6luqwf733TlFcazCMgtTD04mFMlo1kLmHU37yXs3G1xDwN+sq8rNWjVk7Egk7gV8J7d7+V
 A4pVptzk03zTdGoDFywc7OK+hIwr/muuxroRblO2nKiOCOOH7a5Tr6iwd6mwWJLoaxi4H5xZt+3
 AucyvlgDYCxrUcwAXAuE/qOVoRJaWJkeDydCE2PA2f4IH4kxXWi7i7eFbrE5+ecwqV0fVpzxDgU
 uO1eVI9GQiDQxLmrvykUM2EuUFvYjdG5UQxSWJT7nWOp1I+YkSSY0g629c10v0ZqlLysnzLWf9q
 PGJbMOoj7aBpcY5IeJhLURho4tYxIaEgZ75v4X13IYvCPmMw6xW2OmUVmfDAvIjnu3w9YagM6pB
 XhgzRe5CdA2VjSi4y5w==
X-Proofpoint-GUID: 9lGLIEPpJP1Sl64Pv1xpmjpKZ2WphDfB
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1bbfd5 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=HTkqJST8Z-aRQ7syjMoA:9 a=QEXdDO2ut3YA:10
 a=AYr37p2UDEkA:10 a=kacYvNCVWA4VmyqE58fU:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfXy+gSpQB1SUVM
 DH+Sfszot4yrApdbY1/dtnU3MO/OIWhF70utV6yXJm480omaAjH1jxSqA74DZagREFIyjDKeBBd
 Y1mVtlMhRBc3qgdQzCtvGOH2mAmwKvw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110036

On 12/11/26 10:02 AM, Luca Weiss wrote:
> Configure the path for the zap shader firmware and enable the GPU.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
