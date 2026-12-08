Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734991;
	b=hVx20sAX27I8VxQPNlVNVfEhnEjfh/CR7bX4XdiRt0byT44OueMSBmD4c3GJzZKwOr6s
	 +bm5b3682ox2Fyq7K9nqRXdXfXzBkDx++rRipyDa1u6n8pOIWggcKQKHzBN9hmyaR940s
	 DOHIAKUkRA0V7zndxPHUHWMvQA4iPdSVpHOMnVZvslUEV+qmYbL83S1UlFbln8Q9cd+5E
	 t2NVHKVNoYxbmQm5Rxm5fU5FowzxWW7ecDRKn+dB9NKlNuyrwiIznvPgFCUW/gUUFjFqk
	 qV7sECeAohck7pxpETSZy3U55PydxmUJht08vTdNMa4WV/e9pK9qvMc2IMeAbjf5suA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734991;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SF7xsTpUciKjSHeUq8Hbqqb2Suo27AGTEpP6wvprG/s=;
	b=p5c2ffNm2OR0uK2KJqJOMUo1Qkfg16spjVFS+nvums8yd51cqtl9EEIusP83NmZ6kkuL
	 fyYZ0KjE15DQZfmuJ4ChLuFxUNguLNNCZoaAXoR66ejQ2iBuxr0dl8hFw8r96sR8qUTOO
	 mVhzConojtEFgUPapyr7hrwfvVHzVAUtP6GgUzqGtsqekETT/VmCBR4spEwoejdjcUrtD
	 l+Qip+W5DBbMV90z3duRTVq1dBIHhEmVwtPm8/Tjcef//jB5wN+QRbkq5nI23LeyKdeT/
	 j6DHftz7/w39znIqENw7Ip2cnFLCJe+Rc3ZMReL8/spSLr1y3IQYhcN7qe2OZIv3kOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FdqM3mAc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DWEASEeO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A023606A32D
	for <phone-devel@vger.kernel.org>; Tue,  8 Dec 2026 13:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A023606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FdqM3mAc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DWEASEeO
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQJf02119896
	for <phone-devel@vger.kernel.org>; Tue, 8 Dec 2026 13:03:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SF7xsTpUciKjSHeUq8Hbqqb2
	Suo27AGTEpP6wvprG/s=; b=FdqM3mAcqPXcDj+N3I4+8YK4HPA54VvU7tiYn+p5
	KKiBXxz5mHhelE8cv33Sjks+vT1FX14swdDPEBYikTKG/q40zl9m+Rqg3zNPACYE
	E4EQmaWZPry3XeBDMMWDvcDtBljlvRQYohs8q5pJGlyqExtA5T55uXPkkzfgZwxx
	pKcabj/4SsYfT1ndVals4SNQaznhv2YB56f3XYzqQKIIAfmfGXTc75s0sS15e812
	1I2WpL505v6gaM+Gopxr1qcRxfuq983gh9d5GurCXbQXerOLPbKLj/YS2k8TG8EX
	6AzmVW4jqYu69Ps+/lDQQYwc90praI1EBjJCosaLis+ACw==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp95pd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 08 Dec 2026 13:03:09 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67c041acd09so6710384d50.3
        for <phone-devel@vger.kernel.org>; Tue, 08 Dec 2026 05:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796734988; x=1797339788; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SF7xsTpUciKjSHeUq8Hbqqb2Suo27AGTEpP6wvprG/s=;
        b=DWEASEeO1cb5iPp1Vjj8P/vnxRTvpv98jpsH+aLNkDvVeyQ81nZyzMUM7Wverk0Prt
         F0baI64+YX1wNzl+BfbDE9IBJu6FtKlng7fDtke7zP0WjsL6gDNpsiu9dZ8Dbck2f8nJ
         DKWMLYlXXZ1BwCUDRYMeU3fZT+oIM4xlERiEelycsxr0KI6cagklvx5XmzqKcggONw3s
         ++UKrNZAr/jFuX+TRHmEMoqMQAda8loKPrSKivzHNNEMC6FA0tdtvYrWZhvJXJ/3F9Li
         jMWQ6n3iG///CQrPEm0iC4XKSgsiN0fpgzqUF0kZMo/fJIbryRxhI0d6zj+9RdpxFDMs
         ZohA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734988; x=1797339788;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SF7xsTpUciKjSHeUq8Hbqqb2Suo27AGTEpP6wvprG/s=;
        b=w7Ma+abzrwAlbwgxsdZWCUlRVi0VGlINn5tq9RVxZvU3SUZsu4Evd5nt+pqlZGg5i/
         HCNayl+qyXJo0zggkd+7HcQ2H4doYbo+2uTGuBtCBdeQstPcF1hzkf/1CEar6tPuAKKJ
         eLpOfeAeaF1zGlxgH49HBKKRxi7GuO/J1hLGcdOnmPTVZ1lEsm2jY41QFlGP+qfQQeQp
         U1/qclyYOe8IXn4zZWhzt/0Ri7bUsNeestmhS8YntsvdAfK8CzA5vy/X7FgfDJgVdDSu
         rkI1LrIrG7cFsuJheyEdYEVm5j1QqX8YnUEJI8ThpxhMzC4a/qVbEneBG/usXplph4Aw
         dASw==
X-Forwarded-Encrypted: i=1; AL+hErH6NfFtt3WQcpRy3onilKdvEO0CKBU2JUgf8zrgE8FSkh8YEazaKyPpArSsrMTlHtP+r+/3DXHGR9VPkg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6ZMeeDWKC+5MFd5xWoj0c6XZVyIwkftcQm0OswjSU5/k7VC40
	3e6zTOB7tr96ZxkrseqfKNzSRrNSpiWEwbqdLP/G8RfUsDR0m+btg3aSB9knp61Qb6Jh69kvUyE
	dkV8KUFA4f4WeTEiS9wbfSb24NW4vAoexca2tdBMMb1yMF+/C1pGFwAoosV2b8z+JVA==
X-Gm-Gg: AZFdTZewtCGdFB9je9JjmsBhnGWMG2jUBG1LqiSio/kSXfsZGz3DhMw7QVc8BUvmhXx
	R5e5/UrqGdKtBckkHeZ87p/R0kn5uLfsDj69REvDMmpBaJV6hCY7xoz81OoHUWfhUAnuwScJ8Dd
	xI7kZLjb4JG5xqMTVkkCU2sePh/Pm85ZeclNWFSbGwMUmUI6opHCa1Fkw7TLcPhE/orOyEVwily
	LEeDlaNSNd79XCFThGcm0fD0yWZ27lEP1oXPggrXq5F5ZlMvb1XnoJr0eFHMoqujkDE7WTspnnf
	cueOKfi8HU0fFCWX34JoxFdKQrVayFkk7FNB2svENvXGQW6D8J71wrArlWOSOvqUmVGWq4Up+3l
	anWxpMHg/SX+48AHLEDhmADPZGUWpifbfS8H7sfEJiI5JoapK5esR4TQnyrhEYQ==
X-Received: by 2002:a05:690e:14c4:b0:67d:e933:44b0 with SMTP id 956f58d0204a3-67f6ec87cdbmr5157597d50.63.1796734988013;
        Tue, 08 Dec 2026 05:03:08 -0800 (PST)
X-Received: by 2002:a05:690e:14c4:b0:67d:e933:44b0 with SMTP id 956f58d0204a3-67f6ec87cdbmr5157569d50.63.1796734987403;
        Tue, 08 Dec 2026 05:03:07 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c5206bsm71498385e9.13.2026.12.08.05.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:03:06 -0800 (PST)
Date: Tue, 8 Dec 2026 15:03:05 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Joel Selvaraj <foss@joelselvaraj.com>, Vinod Koul <vkoul@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Amit Pundir <amit.pundir@linaro.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Casey Tunturi <casey@samaritansolutions.net>,
        Alexander Martinz <amartinz@shiftphones.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm845-shift-axolotl: Fix battery
 minimum design voltage
Message-ID: <6bcxkdck7oqseeqlmoeu5kir33lfjxv4dwoq6nf5jotv4wxb3q@vphqzxrnvm2y>
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
 <20261208-sdm845-battery-min-voltage-fixes-v1-2-5146981795fd@ixit.cz>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-2-5146981795fd@ixit.cz>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX1zqH7FBJD8Od
 N43/hjopi/buIHzi4M/Wx55RBLJzHRcFO+1zftQ5zgLKmjfYOEgylHkB7V5vdCRT9/eyCS2KAJo
 lirRExKsEGZmJsh97TMrGguDdxL7Ku8=
X-Proofpoint-GUID: A4zwnRsHjkWsO1-0b9uu7-PTEqqtFrBV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX9nUQZbLCjUbM
 XDkYzcB0aHCFrzbub+msOEi3WzJ6pzYg2RVJAgIUON51L5Cvvfursvp0BHn+g4iUlUMNXz4SXuK
 lh+goph6X3RoNai83JfxBonJ4PVKqy1O7mUsPOHdAABo+KkkwumoI3ZDBz3glmFsFaMekIOG9pJ
 4pSa66zUWOhSdLcTW4iWfL+NHLlbbonx8FqxPDMJrPKjUTAAvfZD8fTkKXpdPIiwWs7oIqHfChM
 Q4CTW5Eq+xtsimUlZUtN2d2BbnwZ+Gy1XgzWH779TtqTe/mi99nZCuRfKD6hSvMX37viOTXuhV+
 aO63ss/vx05CxFFCndLYmquEvytD15Df6tkMsmCog8oRhDy3sMrTKBMGDVdwF6+P68HNfl/xaqI
 Vda2n7GXf411+ynRAG9WIjmCVQqnuJCgpI/66dDJJsckKWSzBu40oNUPqSGENyFmbXNjaFCEJVu
 gqCcyt17/J/ZjNviVhg==
X-Proofpoint-ORIG-GUID: A4zwnRsHjkWsO1-0b9uu7-PTEqqtFrBV
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b18000d cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DUlCjFTK77gxRkzEdHMA:9 a=CjuIK1q_8ugA:10
 a=zZCYzV9kfG8A:10 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080044

On 26-12-08 12:50:29, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The SHIFT6mq (axolotl) downstream battery configuration uses the
> PMI8998 fuel gauge default cutoff voltage of 3.2 V. Setting
> voltage-min-design-microvolt to 3.6 V causes fuel gauge drivers that
> program cutoff thresholds from simple-battery to prematurely report 0%
> capacity and trigger low-battery shutdown while substantial charge
> remains.
> 
> Update voltage-min-design-microvolt to 3200000 uV to match Android
> values. In the future, after careful testing and verification, we could
> potentionally go even lower to 3.0 V, but let's play safe to not
> accidentally shorten the battery life.
> 
> Fixes: 45882459159d ("arm64: dts: qcom: sdm845: add device tree for SHIFT6mq")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
