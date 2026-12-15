Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326828;
	b=D5Vc3NSjh43a8ET8qOhAE4tqJ2Grnkbe1D5jYnS6hpAF+3r81y8TEHHLoW1UDJS/BR/w
	 YwAbhOpD3alAr5lG3zDLD4esj2E31jLogKKwHUoBzzZ8WL4XnV533vrstRxs2AzQJs5hv
	 cUn/78aT/RuYBmVSaUNkPHrwIT10yYFW9SoZS4JIqWFsAHvjII775vqBcNYH+4Cwqf7JE
	 UQr3aPzxmzeLvdQY2lSnjs/QASNWomU14Rz63UhJNcxW3b3XEk34z0meowWZvEFry230M
	 gOoRzYihyviieEPy07rBEiaqBA4ycUxWFLFLvRsg2dQqNr/hzqajBjkMqw+rkvBbQ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
	b=K45pfN+beaGKuija7jw1LpVIX2jqeHqHsTWviayaX81+RVmNDV5L76E9Sc6Nmwy5JER4
	 p0jw6mpft0OcZibOA/3UrMghSvYtVR1+Q7IaMDFU5VlIj73nRArZPHj9l0NRHZ/Vk+r8A
	 cHiLO93cS45YFYtU0s486/leZMU9Wwt3GP3GgAlNtM+479Ojt9iBz6VSOn874fEiPieR/
	 AlchKP5AJQ0pPuz4vJ4q/1w0+y8aE+GpXZYLaIAkxN7W0cXF2tieULfVYRccQZWbiKOCO
	 6PuQZCBP9H0hhMAQg65naXBlTX8B3BE8OtdQKeDDcV9R0hDnblTF6m4Ok1ICYtYK0IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtBpXbpf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4+4xjsB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C61D606A326
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C61D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtBpXbpf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4+4xjsB
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9LgGD2170369
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:27:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=; b=DtBpXbpfaxtdgFO1
	8Ru0Oo53uZXV+mTQe8ZvpMfMt6RZnVE6j2TF+UxUgfc7RSzwSRG8greuA+42lHYq
	BPTJGKIxumTxHV//z172f5Ys5rkjkc51CmLsW0Xrde6ROlHJPO1m56ExEql6lJRs
	i+3B3epBTYf+tttZYFkOAx9C6ESfgVYBfj8PTEQKctm9MMk2+wiLeDQ8f4sT291O
	r9pXIHdcmxQOkTujquhulG7QYNNLcKGSXQ12KOYpTaBUWDCwmBW3QsgMF7UCJrC4
	3nt9epZHS6xWGazV2bWxNnKwIEhOGdPcQ0OaD/WrP6gZ8kaFkMoEL3Ao31pDv1WH
	XTNM4Q==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja9hcy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:27:07 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1041711cf.3
        for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 01:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326827; x=1797931627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
        b=V4+4xjsBZ8rXoLkZ/B7eFLpKWo7HUGBl2IFcfZrNBg/8hAUtEE4HBI0LaX9b6FK9Rw
         e76v1mhzf43OQP+nbYKIOr6YirWVFLzSAaL8ZdfkvuVVuJLEGYe+klYrvtOKFaox4Dxy
         YmfsXq0LSrBCnA+X3A8WGBquyxAGhZ2FCUJar/39jbD13Tw9/1yn4ULdeh9pMEbDmePb
         qlFxoZZGfnSe2/1Hd4j32Uo/yRHGyRXoDSWLix2J6h5lyMS6sp7S84IiUU2aP/jX7ZS6
         poeSi4SZNaNFrbZATJhTLQnVI4YGrtm29t3gMdso8e6mprAYqO/dBqa60F0fMeL25z4k
         4pHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326827; x=1797931627;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
        b=OHVFLfUPjW8GQ+nJZWFdh384vTOXIzIZcxiu1Rh0WnOboV64YV5aiBHvMZi7xg46fu
         A/mBoshPg1JWRslcmhg+3ynsbjnYeu8x8fLbnOUNybx9aF5UvGBa6cm6qrSi6OAQpn3M
         ZePW0VblwKutWDakACmdkPjD8zmcA5fZLOm+lUKZYPhRuJseJBNFp61PcYFT7aK0lHGD
         N1FFtWOrUufLLE4UmG4BZa5XuVy4pg1YT3dlKqrAz5l7s5gRljxoXmvCYCEKWNyu1QE+
         /uRx+mAknYVQ0CD6YYpPuCoMwP2TZ1+N9v0WqeS2EFTuPf6Wx6nBJqiWO6YM8gu13T48
         iARg==
X-Forwarded-Encrypted: i=1; AL+hErHTA6QV9ibE4e5xoZMGxwPA4g6vW+qG2PQPuiNW2GDiP4g0koQSYW1AqP89tCvwRx+0/Ggjyw7nEDAXiQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8h42j4yh9wxdniB03GdEdZ7lnI666xY2LFI8nOIhB34MxdyDIb
	NeaWT3YdUXO8gl5jnkPWY91aV0MmD8eHoUksTU+WTNL4bc055SA5qW5iyaHewgnkdDbS5sgio9Z
	34qFHaw18S4l5udJYna7K2k+Weuz04DRlXrBDrK7rzFuLYw4sPkDKZWeYrpu3vQWEOg==
X-Gm-Gg: AZFdTZcE9JM2j2CVTe2CorIxSskjVmY/Tx9cuAm68MWbIoIy8m/G10ZDRzlHO8Y70Eb
	WNIJ84UN+G9pteqbUJI5LfhBsNpl2T0ByIfLGgrFxCS6nCJCPWJS0jHU2oOX4C2RWiW5XVr5E1I
	VHfE0it8iWjNECtHpHxYuVun5xphrbKDrd94DEtEdRE6RPyBc3feLgJv566jDPMwaxzQbPt8qpZ
	zStBo2dTA1Fdmqx1qm5UDzJCyqH35HCuQkiQPqDLx8H7WYUS+ZBueKZdiRJOGhrFLik8cwVKbGX
	TA8tVkBiX7wNZGo+X1T2n55xiBi4qEchNgvw25gGTIAlfKh7Nuj10ck0hM7swyi4z0eLOdUbxAG
	x+gRtD/NKOYpgAfbEdd3uR+H6QorZs+Yjp6+mu68WafuA8vlyw7Aw2joWbB24gn3d3mfMUNk=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr24218351cf.2.1797326826730;
        Tue, 15 Dec 2026 01:27:06 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr24218051cf.2.1797326826308;
        Tue, 15 Dec 2026 01:27:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d3914sm35863466b.69.2026.12.15.01.27.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:27:05 -0800 (PST)
Message-ID: <55bfc221-ec16-493f-81a8-645ef0eb402d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:27:00 +0100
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
Subject: Re: [PATCH 10/10] arm64: dts: qcom: sdm670-google: Enable fuel gauge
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
 <20261209-qcom-ported-fuel-gauge-v1-10-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-10-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX6IR8wJCrrCb9
 JFz/qbcRA6s+7tkCiLkZBcqwqXTkvPYXiMdwWUugtB5JYkK8afesFiJpUoaz05l2931vthAF18h
 z5BeQfwe7kxv7gLA4gFpbWUE6g60CFQ=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2107eb cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=IhuqfWBl6p22UXEeayEA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: lzI8oN6APc4_hFjuFt1gdRLzws3Q-NH1
X-Proofpoint-GUID: lzI8oN6APc4_hFjuFt1gdRLzws3Q-NH1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXy4tECA+f52rV
 lB3pia3tvKoxZaWjCVT3wy+mbUpD71MD2IiVe6qBrjSHwVH/Tktx//zPZCsccfR9JIxdtHwDrow
 Ck8GxkJeHmAXC2pTRg882Sc5RBNbiTjfqvRyq0FqVZHwlUhpTGYvqkDczI4815YfxeZi/DPTlon
 +UorQUCA4F/zsy/8vwTFFlE+AjxgQz9+y2TQcN4KXE2DPbh9D9/2yHegPUlENgB7G/rfCIneS9Z
 jqgilGxoTXt0nqIOOXdqOa9q6epi5F8uPBERqDTicsrEFSF9L1BdMhVawST2AmXnbLMVSQWRMTZ
 J1ImxrCmZlfiTmpagzsx11eyaAhGuT+FMgS9Yc2QVUDcT7BZkLSvrNmUb2jvVX7z3M4Uy4DNYHl
 +AD1KNzNrCn4s1EsLa868Kr+3TAyD8/VQPVUSAmRN+cL9OAjosmeysYmoa2WQ8vev94t+rR5TZB
 e3iJC5tycWWrYyWwMWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PM660 fuel gauge on Google Pixel 3a (sargo) and Pixel 3a XL
> (bonito) with their NTC thermistor coefficients, BATFET current-sensing
> configuration, per-board charge termination currents, and JEITA
> temperature ranges.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
