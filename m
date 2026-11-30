Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032348;
	b=ZrX9Tb+SZt5uHqxXbI1r6OmlwJQjaGRo1f0K7knp0zZI5VpjfSpWBB2t3hmqsPaeedhY
	 BA7mpAu/VN6eJ1iDDFz2DGcB4zg1ks81Mu1+dLPUeSYY5B8EU7LnV3FYySWluw5uIUlDh
	 gRDFg8XSUwf53466ImF7Y24/+uG3IvUz2SBFIk4ynak9N6l/Tewb0rK7/Xsoz+dGEVLn4
	 LtPtLNJCRrndEsuSyjGn8LZp2ereGoZJAzZElEp4jPSFPx6td9QpvZ7FjJWRT3H+wdvdP
	 HO6kGyl2zWtT220e5XjKngJeekRYRc31mplX2PAkbzYSqWa5pWxEJTgRLuuN/l94lbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=;
	b=OpmHB4N2sFea3Z8nIkKviVQ/tr/ihwzFx+Utbj55gBFwWZDWEZmXbgEg7EYAyqae4Ch0
	 W5xIxf5i2w6Y2DWIF8Nk/+q1AlZDwRp8ST+/EuRAqfFjUY7tSHXtvMSk2xWWVpoa1Tqv5
	 87l32h3CkajrVB+LG4E9bbq8UI7FFCXu6t8Y5jAElqrWU/nuwlbFV3KBIKgcviR1YI18M
	 QPlJ1efQFmfFt1i7JUobz0gXvhsfQIHNN1tEupD25G1U8zqhjmmTJt4b171tEDeNPGTlB
	 BWdpM7mppoo6FMSNi6B/cbCihMCwqaQK722WVkq247ciJQBFVQRf7QjjhlRjtkARuwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STRgnqsi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ig9/qqD4";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA61A606A32F
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 09:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA61A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STRgnqsi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ig9/qqD4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V1d92004107
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 09:52:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=; b=STRgnqsi0MwS+WvE
	A2Cy+yhKIQ8rB62F8ZwHgub58tfL85Im8WMHRJ03+m+23DMfULLA/4U2VsexF0M7
	3MxVQSbGm91IAzaqVtZM7+bfXf/0cknlrfCxWx63ctDbEwMRas2gsGeBcxdUBV8A
	xUqoGnWLfD5DHK3sE8zrjR5a/bGxcMk+lT2/ZXhkcWmIIb1KNhh0/Oh1XGDUq65S
	mJ/0j6aU5BRmOKEkA/V8t8Omeon22MX2d7bJ17/y7vmHmJZKoFSQa3a6Ch28UyOI
	E7LVWSKJWK5WyRSdWR/1nCV5TTO1q3zjco8Ve1fQdd/s+1O9yjy4KeJbd6hMUSyX
	e71D8A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gqm2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 09:52:26 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc507006bso10157181cf.1
        for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 01:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032346; x=1796637146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=;
        b=Ig9/qqD4dZ9fFdDJTLnlQOFDIKY95hHIn42TKBkkRYh+rm1G+QQZGcaWovA95rSy23
         VTN5mjwUTQMZ0mHHrDag/0cWB7JgGzRIVe+O00HPE7KV0KtjDsUiBZ9zrCjmgIdhC96v
         IsO5h4bWI3IQROA/8dq0C2P0uEzsdfVxBAVGEZ+63gd3UgTPlAWLLkJfAWVHmymwu9td
         agH4nofzUz4tiFzJqSuJZBt+1cP2MSkjrMdcpq52kgYFCCh5kIR6e6CmDsCcT3tNl8l/
         sXdMAwfiY07FadaOjvyQjwngX6d63AXxxxgzvklYcg/a3nmuKCZL1V2Tw0qrtxQBj/9g
         JBdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032346; x=1796637146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=;
        b=PW87eaoGZpaU09IFoFO2ijY8ORS+6yTnCCA4n/5s/gr+A4rjj1UzDnyaH+2h3EF4jj
         gL5fKFTA/WVsQ4FuZi4i58k7LhZ+IzyN/HN5d86PtJfW+HVpdoaw47k1bsOmT80c3/XD
         a+mCBJkJ8mouGI+ysuH1aMKo/5IHvUXqCmComNCXApdvSLHG107DriG5jaXFjunDUE6L
         ycSW0QVjbRl/Re4puC/FoJhNwBbqgwSVLA+klQYwUn87dOQXBRzTN6Yz+3dRBpKvLsNn
         ELWJXbLxLrBv6yc9zbekdhhXdSZimUgmqXoe4c6Fsew+zzEmqrI1GPOoICjxke9meU7n
         h5oQ==
X-Forwarded-Encrypted: i=1; AL+hErHa8qWRymD1C93oVH93tAUK8TS2p9+2t+ypq4gl+zLT7as4Oj18sCAlHCwRUvN1D4+E+KqtbSAGmd4L4g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+4ufqWsb9BzKURpRjH9+wc7wMc5ZPFw/aVNSX/TiaE7axyrPqf
	mSy97EVz4wxx7OmQ/yqs8go4z7NTg3hMbHIsJ5BSGRYR+7vX4uekYxZbba6zGlgh0gR8OD9gtRA
	1XbkFJNBv8Sggs6tVR7JcefbRn0CGe+jYk4Ds4rdiWp0hPfYqfF4X2kBgqKbT1p11ew==
X-Gm-Gg: AZFdTZekCqI/d9UNlfU4ieV6nXJ40J1rBzcZxeOL0CIDJiXrR3E2bU8zI0jfrKXyHSt
	OGa3EY8f+Y1XyCvk0dbsB0q8ibIrmP7W1J/ZOmAP8h3TGgw57DEM/D3N/CoNUn9u7gZAbR0tO4k
	RdrqQgiXCLw5EB+fHRCnMnSiOIQ1RyCvlEJSfZMIO8zah2buEi+vuixZsU0wl76r62OPOKHq8jw
	rOOVVtMr2brxwH29QS6AfC4ELFf7gbk9Rbf/Fysw7mu/yOEzH/gtrdrQryWRYDIE7pN3S1neKvY
	r3rmVSLrp3piV52UxbDMM78tkX2VgFM35pHY3S+EHnYTm/fK7zkS9iNhzSdKjPK7IkJUr/zliKZ
	yeS2jko24sDkJB1DfOjJTWckG61YRRB813/ScgH9dhOS2dJ//nK1a7ylhktlz02fuDDZrMjc=
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586508751cf.2.1796032346190;
        Mon, 30 Nov 2026 01:52:26 -0800 (PST)
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586508341cf.2.1796032345775;
        Mon, 30 Nov 2026 01:52:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1130736666b.53.2026.11.30.01.52.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:52:25 -0800 (PST)
Message-ID: <31d3d138-f9f8-4289-aeea-e36adf2c2572@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:52:22 +0100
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
Subject: Re: [PATCH v2] iommu/arm-smmu-qcom: Add Kaanapali MDSS to the client
 match table
To: venkat.yadlapati@yahoo.com, Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261123-molokai-smmu-v2-1-b269afb64de1@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-molokai-smmu-v2-1-b269afb64de1@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: uWfDJg6njC2w8QYFBrIwgyVY7gdlWULq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX8aHb+bWph/3T
 KFpbdjbCqSF/2/Op+Ai4e0ipZuWEy0CGiEMalETleXuDz4Z4oy7vCxoO2vgYfT2CxxC2yI72MQY
 1SDJpbzOxkgDH1NwYOo22EUFiOjmZT8=
X-Proofpoint-GUID: uWfDJg6njC2w8QYFBrIwgyVY7gdlWULq
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d475a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=ErhbRJfSu3SVNpJovMIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXyidOCawwxWwV
 DhcVz2skrNMbsvSztP88cnW/61m3nf/vWxN8QpMAYWeW9ldFezdHRwfRdQ5mh3dBEK3HtokdGTd
 Qm/hwQLAWfxTrJmdC+2riCpalFuNRCwBjsFip51u0tv+tWQBzxDOAtns4T0bWkEt3al758nRGA7
 pvpsE7wSFP+SUbx9rNLwtus9zB9i4wH604FN6TJahccRMH03EEVcthT+APZyurbzbuV71WnNAqq
 YlWE8gGCAim7myc2Q4lX8bI8zjOI7Lrfg/KIs2Uqjnn8n2W/qgwEruqzWHh/l1Ifi6QoPh1gF0p
 FGIdHV0yQQMSfGWRCr2AAL7iuy6OMfxzgOhGV2g6L3BSNMo/CqkQiXZvkpk0nBPfH0Uy/jMm9IR
 ShRnsJYOVZ6lnyCHHEZ1zJ8p5zTeHDfJZ+vAsFnZIRiVVe8s4hNdiv45rXnJhsPjDPosRnWT+1G
 S4ATW2FZFyEqmt7K/Lw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/22/26 8:20 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The display subsystem on Kaanapali scans out the bootloader's splash
> screen through the application SMMU. Use an identity domain for it like
> on the other Qualcomm platforms, so the handover to the display driver
> does not cause faults.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
