Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916647;
	b=V2PpfH/6azYJAIBmFSRXOIstf5CqRn7Y/bT4XJvTXT67YoPddXVns3EsVBbYoRagXO//
	 o09w+7wcVwrqNzI3RLOPUZ6rUihfTwZkpqMIUyRDlJ6a7AZxs9AZKThoeE+8/wNN5ltA5
	 eEmt9NdTSmFmOAp7dGFPIX0tGz7TkVwTPE6Sw72cY8zGe6mtbE6iNdqGKpH87j5eSA58O
	 AXsAnnk5YvRRREN86cN5jFK6CDFqpHga6r/E8Zes5StPlccw3kI4f80l53xSlVAS86pTs
	 q7ba9J7OcRiYcBlKvZdwlev1KcnxsQ9uku+RWP98ibkMUYYhAKQQQLnGP+zvikiKj2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916647;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mT3Q5dWdk6XGDCvUwafeVa0+vXwywlDa3ywsjhvUalM=;
	b=UgSWT6estWaXdguAszVp63/uYc+aE5OCVWTLI/FW60okX4ERWwb088vGYUu2f2WN23Nd
	 aS4n+JCa/WIOI6F+nTDYG82rNPFJuvK9hM9yrXOD13eZTA/Ql7tq8qqRVFiN4Za4O/gWW
	 NKEjtF4TLDiw2mmAA/5bFm2Msa9RbXs489Kb3tSiabxzZzJW5qU8BUkZFeG8vovIxRSnz
	 YMld4VtktIKuqYMMNRkglOPiXTFONE2G5FQd0PWDzjthMsryFIzebYFZMEQF/KMHeLLao
	 1GRcbrAgOir/n+sxIAV9DJNyA0vvfuAgnRV8XYjTDyTlg0EoJd+0iINCicXT5RjLhiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PLoEVw2H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYt1VWsP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FEBF606A31A
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FEBF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PLoEVw2H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYt1VWsP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEvQYJ1930669
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:30:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mT3Q5dWdk6XGDCvUwafeVa0+vXwywlDa3ywsjhvUalM=; b=PLoEVw2HgCs/CAfo
	6j8YYqVzItutNFzCBPpxbTt4CjZRcw7GGptm7jIcYOr7tRz1dlZQZtlnAKUkzFNP
	rp5Qt5j5YpwZ+I1lTNPLhiky0hHS6SQs8knrHw2KFFSolXayhdhnlTPWHFWT6fny
	llxYpWRZHVqKEnAhl/12JGRA/FEtALb87X+KFRBeqiIWWeE1Hqxb4Yqn4lpS9fwT
	EdHgo0L6YMf8Lujpox96hLL7GiMoMDUNaT9M0p47i1einaSHae8m1dHomrVQAQlD
	EtBIaYkkM6fnY08/jfU2kVhliWI5D8L9/aCOP+K+BrK3ugu2diFqZUk4Y4HntnAj
	NCsyPA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfxa38577-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:30:45 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so443137.0
        for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 07:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916644; x=1797521444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mT3Q5dWdk6XGDCvUwafeVa0+vXwywlDa3ywsjhvUalM=;
        b=FYt1VWsPedWlXPT2u1adftqxUbGZpga0wDJmVccMMDbmcdRUh0v9l8qVbry05nKtp+
         UFB9F0WRE+WRswJrJJSHKr/auA59E5aOMjSPHNnaXLgwKD0gASmx977oSBDKGDGHmxfh
         0sHm2EKLt7zAPI70BJGWSxxTbDLmn2Nf6oY+tRHhH6HUm/Qt++XYBZMpZ6cYEstldeol
         uGirRyU69azuviRgnIuLlPatG+MQGj3zJ7QkzaC8Auh2YcWF73QqpthPTB/klFTQ9NA5
         xE8JvDvgZKwF2fIpkB8KRFIg5z0hwup6P8JxnrISZpMpZzPS5w5nS/iX+jA+hoLiSfWO
         vk/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916644; x=1797521444;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mT3Q5dWdk6XGDCvUwafeVa0+vXwywlDa3ywsjhvUalM=;
        b=f2qSNlXFLPDuzBn9f+T8hb7lZOUV90KnjqtxeFDB5POST8koFPEJiboTbeHaz1cGp6
         rA0eX6fHBrcj7Q6jPsFLrzPEL5o8ASFI0QF8+XA6dHHiTm4YKqd5NiCAjxweKtuWrM7y
         M93rXhZ5DEQ0TI/j1fQ9D6xLvVLVioZbyKwugVECI7kFPCz8MYho1NVWGRDX05IkmzKi
         O3qX3lVygO+JJNZVtdSzS1gOshfHQ+bQ9Sc1u3lm1MAJMvrMNWVDiqVxk1VJbvHnQOnb
         1nPV0Nx9N0JZbYBzJ4Hsjpkkwan6CD98LQckAuU8DT+Q2XV6hOkeF1EgB2fIQ37ltMsp
         Qz1A==
X-Forwarded-Encrypted: i=1; AL+hErEdgdcJ5eOAt+HczjraUTwBFU63nSow4y+SsyLSEw6YVTgKnnYkd/9KFNHRps0XjgHWvx5HHGUTGY0HMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGJCLq3lObNEVubvQB5NCmQmRKt10hMZYVH08h5ME2mvX0Mno7
	CnQ5aittS/FVfyK1dZ743UVqBzAImplHK/n8mB4rVt+5k2+Y/syFP7B7YNynxLHrk1Iq6C8FBur
	GrWKmsxI1g7b8Zl6eUX5J4JcXjXrDbn396rMyuWaMOfWCYsJh4mbqcypbnNorcn8pqg==
X-Gm-Gg: AZFdTZct9Z/BYYepwfp9n2CujRDeNEMaLOj3JEX58YES2gcyRUkro/E8ZuQNGdQOSph
	wf63OUTTMlU6VVv0+oRqw4dfxdRDkDtrpCNvqdwvMER4tQM6WlVrccX8a4xzPd1Su+7Jl/WybEa
	JCH8KIlDJLIvPtU96U8S9vhjPZ4GVwTXNBQJefHDREEvM0vlqQ9JGC2Lwi7jgv1+lukPVFwqGl8
	KzoBIczWzyXLlG05r8tO+fSlYJb0w6Ru6uuYoZvdE8AQ5nUBTpq7RDpunLSDhMhYxJxsek64vQq
	O28eY2BvbbLDrAqmfRv+awjqfh78tMskKzMOBWJwry1UotfSaiLpKonVp5tHXuCq3l2BE/Jpnil
	dcJKqFFS4KsnMvHUBL3eT86CNzffw4K6ciEVBgwwfKsoxf5Jyp9N1cu+Zzzp/BE0afEdJNz0=
X-Received: by 2002:a67:fc43:0:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db4ff28ab1mr3402663137.1.1796916644377;
        Thu, 10 Dec 2026 07:30:44 -0800 (PST)
X-Received: by 2002:a67:fc43:0:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db4ff28ab1mr3402616137.1.1796916643795;
        Thu, 10 Dec 2026 07:30:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665f7a8sm1864392a12.24.2026.12.10.07.30.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:30:42 -0800 (PST)
Message-ID: <69847c2d-4e6d-4006-ae60-bfab0db00ea8@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:30:39 +0100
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
Subject: Re: [PATCH v3 6/7] arm64: dts: qcom: sc7180: Add CDSP remoteproc
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroksm@mail.ru>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-6-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-6-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXxUcpiiRVL6mx
 jyrvWD3JZ3NcYC/P4WYxwccQmIgcJ3NmQhiGs7PLnsOrSLDbMZVpAlcu5Z9Q3AUR46AdtUvKLEi
 pRk5MOh/xOXeVsSiDWTNAFw2CV9GO6CwBwEcxEbdYsEj8wYqme/6RA920jZRWqbBFhF9QRFnw+5
 aBqGN7/vyYalCdyw25TZffq7eUNvFbuav/dem4IxqX+LgV78TrYJpAMSDjrrrPsSHp9SAO1htGx
 7reToIPb1o4f9JbqoavinySBf/scIeZNbnFfrhLhxGbRtURbzbpRQaYjGRrJ9H0B9ofd6FQ6itL
 rjK9+H06+tMCMWs86jwwLM7WhtGJtr5Jxrcj2IGqJQABd8q4JCch5oTiVWmplQ0d2EZCYtGNmQg
 94Jzv9Phk4CWVtFWGCA410p7GlltL0Q93O1wNPgO8yU6/U97EuhwLJukz4SYk5YCS0I9fqjInO7
 NPqiFi+0dAXgeUd4PMQ==
X-Proofpoint-ORIG-GUID: sx2q-a1xJyKSD2RBTkMwguczeaed2X55
X-Proofpoint-GUID: sx2q-a1xJyKSD2RBTkMwguczeaed2X55
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXwQEqy4hKoWim
 M57UU/CMJs7R4B2ghx9FuwZc35w9EO6YMzjJ2tdFb/Zh2/RDIer1gzYdjRtXyIknPFJDNLlSGiY
 SQSp62P2KrKP13IDdNO8WkeC6qEnaXk=
X-Authority-Analysis: v=2.4 cv=XZUcX455 c=1 sm=1 tr=0 ts=6b1ac5a5 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=RgBw9RmQAAAA:8 a=pGLkceISAAAA:8 a=LiVT62xij_yGLQ39Dc4A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> Add SC7180 CDSP peripheral authentication service. It is fully
> compatible with the one found in SM6350.
> 
> Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

[...]

> +					compute-cb@1 {
> +						compatible = "qcom,fastrpc-compute-cb";
> +						reg = <1>;
> +						iommus = <&apps_smmu 0x1401 0x20>;

It resolves to the same thing, but please make the values | 0x20
(so e.g. 0x1421) and keep the 0x20 mask, so it matches the docs
exactly

And please move the node to make it sorted by unit address

Konrad
