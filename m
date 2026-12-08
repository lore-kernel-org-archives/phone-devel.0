Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734980;
	b=0P8cJpVtAPlSFxkeaqMe+vMXQ8UOlkHm+P7VevywTZn+rIog0kXnldsTfuZrC6DzmKFy
	 b/2u6l+Lqx4PJIlHXBPvKsyNjOfBwS/BD/S92++q5WZnNrXMRF9APlrCspqamxpHAW03u
	 kFo5p46JF1DKkhCwxSAqsM5X3Zno9P7tDthzemqpWmzxJ9I795ryu6AjoSsqEWg5RT/WX
	 ttJLWOGVvHtKeXkN/ZT+qOsrvXIlCTKWxEB+5ClTyOgLZw4i88ReFGviTWt0lcWNpneBy
	 e53eM2rX33mI4QxZrisSYc1Pfd46Q5zBQKYEgvwyjY171TjRtyGQ7tohPlFENVRS9Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sF7LufwiyboyrRiIjIw4U0xr/CBc94R4wvopTDWgofI=;
	b=UvOZqRuOjbwMeL2mwtg6mv/XQ03/ISVD9XSf8EbyBYjAaOEZxZnZLlD3X+A8hiOd1Pbp
	 kvI8KzOLYDeL/KX/+LZelmWuMIkkz4iP9OjjHGB9IAwkXVqf0gBPFFKIYjFqY7BHRWTko
	 FglPMx6jcknn4+PB+vfKCxY9IOAwK7ubcF4fZ9jsrcCufebTjNRNl3O5OYkk4nwmPIp3w
	 60X2iPzXqr7cLMwQrp8uLyK2B8sZ3rdWpuyKlot+4cnpzavxtczPj3NNocIA5LTqdK3xy
	 aMhTUpfBoCohzr7gzRZo7ton1NmH20jW8fheripFYHRp/pcnih/BrSClBT4QDMxL1Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fvLzZdsg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z1GLrws0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27F1606A31D
	for <phone-devel@vger.kernel.org>; Tue,  8 Dec 2026 13:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B27F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fvLzZdsg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z1GLrws0
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQ8Cb2634921
	for <phone-devel@vger.kernel.org>; Tue, 8 Dec 2026 13:02:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=sF7LufwiyboyrRiIjIw4U0xr
	/CBc94R4wvopTDWgofI=; b=fvLzZdsgwKNLo71tCs2mAtuve8AmBD2o+2KZCupQ
	4l0svrCkfwaFcHXJDoAG6FRqMijvzQyTK3ApFCtQpOIrFZQDDW74wR+avZHDR0qx
	5+/98XWgv8McMGfmm6YMfrg+j21S77ImvNTuUaBU9MaTiN7D76pVcN4PdKTKWqh3
	3xXcM4bI4wvbcwgfjQlrlhN+A5CErvPRxDZUlwamCPG40iC+ZJ1Z+W1wuW6K56QE
	uKyHZHy47U07DKHRi3EtpxLoZCrrP2Cxucq0bWCkVtsxhxSyf5MjPFvJI2XaLRH3
	/9XDmMTltZbF34qZpNe/+Ua54igd1K1sOVvZuAb5Kx1dNA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gwxx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 08 Dec 2026 13:02:58 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4d9d2e261so64470967b3.0
        for <phone-devel@vger.kernel.org>; Tue, 08 Dec 2026 05:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796734978; x=1797339778; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sF7LufwiyboyrRiIjIw4U0xr/CBc94R4wvopTDWgofI=;
        b=Z1GLrws0akHZ297SP9CsJ/oR57P5yGN0ccag4VHtmQpWwpOGwd5qpd1RaZIG8Kkmxx
         TtYJqG4nD6SdHyyVSrnf5oOEXbCLE3Pd6F62P1LZ80IqifO4Dbzvr10/rCMml8JsqKjP
         r7Lu9VkdsiBCr6w7jnTZlsEFI8oROCULDoNTz39/sC9xnBOb87HB0JoAxm7uw6/EDhnw
         qg0ow8KhKXTSQLnSR2NPPI8pQGPTOiwzM6OKxOcWclI2orGeR+3eRuGtV/GcZFmoPXXK
         cs7Yw4Fik0dgDCrHAggLkoTiAA1juUUFtAjFL+sivwPgLpjLzHByiG7m7D7M9E4CV6LT
         65OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734978; x=1797339778;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sF7LufwiyboyrRiIjIw4U0xr/CBc94R4wvopTDWgofI=;
        b=I0EcLsh/f2LQgX5ECwp2bOvzRXEgWHwnRFWICth5uoTh5Ml8TeGfSv5B1LmUU3oJ6V
         WmNrxUR0fvcRMjP8xkzRTGQGZmaz5vY6PE17t1Q/tRbuEgQr6zZRJg++rC86RFYcMNhU
         s6TNu4Fvl5gG6LVnLyGm4p38AZEZhpXl6MTSzAumaf3sKHNBX2pHxmy5EISpEC9/b5Aq
         EWkbutV6+za/k6o2q0hhrTg81sTUfFGOrcJA3U2tw8QpQMtC0eXWsUJAlVv9lHLXKiKN
         rA+/RcRJBc9/KZJIx37KN7USjp2PKybaPmIuc/sc1K75mcFiOLcuhhnmWG6jof7bWgS9
         CcUQ==
X-Forwarded-Encrypted: i=1; AL+hErE15bLHb08jySzk00hnsGqG8jPhreb4iAroEeVOdUs3s4Z+o5HstPxU8E5yVqtEZvhYah0EH+JQUSgh+A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFnIP3XFpgUBWomWjwqerV+nzCwLsSY7UkNZLYCet6biMaHZXcV
	w6fOzgRV5h9YcB0hFCLLt9mHwJfUIp+cfmnbkwOpsmqA1Pb4lVJeJEJkTypTA14KCDyH1QSOKs4
	0roiNYoIjfbKj5HryHXiM/JkWnoj/RnA9nhha+NBsz4sOLIfmX2z1SIRgcjFvnhXmdQ==
X-Gm-Gg: AZFdTZftm02DbGGjPuMGcHERObgmtubNm/hrIOyJh+L/xxEWz3XPxc4js78dY+lsu55
	l8SNIwD88t0CVdkJvXRC/7JcZDKLXTzuhEz2/ZRaOPbuoVby3DviJTCtczfkxrnkTNwQR7r4Y53
	GucjRE0InF02dcyUw8qGZFFwUIc19COOTk4QHOa3oWRKA8nVdJjL3WPzV5l5iRvFoyNg2mt106m
	bodI3994eNigwA0rd7HzHhaw+yg2Ec4jsqk4HtCWWj21hE460yuvig/PS/IbM0M/M4fE++gphSI
	SYC/q6hH71zovMjwbR0t+Yts3L/6WUL4ZNERBXpiJM3B9KIuTI3SzYLzjiQ/kQrc6K9/mzmRHxB
	Ki3lqUr48WUSPhFht4bZYlyTh1T4oxCnXYcceU0TN2PvGQGLG0W1uFqcDxK29
X-Received: by 2002:a05:690c:4b88:b0:8b4:f218:75d5 with SMTP id 00721157ae682-8b660d50ed7mr49548767b3.50.1796734977837;
        Tue, 08 Dec 2026 05:02:57 -0800 (PST)
X-Received: by 2002:a05:690c:4b88:b0:8b4:f218:75d5 with SMTP id 00721157ae682-8b660d50ed7mr49548547b3.50.1796734977088;
        Tue, 08 Dec 2026 05:02:57 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bff5cesm72571235e9.14.2026.12.08.05.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:02:56 -0800 (PST)
Date: Tue, 8 Dec 2026 15:02:54 +0200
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sdm845-google: Fix battery minimum
 design voltage
Message-ID: <424jd4kjgqzm7c2oobm5lijicl7426xlo2wchlgoiqqhhuknm6@s6zkhinjgv3m>
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
 <20261208-sdm845-battery-min-voltage-fixes-v1-1-5146981795fd@ixit.cz>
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
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-1-5146981795fd@ixit.cz>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX47DdhA4XCJhb
 uEksaGa1SLKim9+6EePdAUKiU8KnvL+hwyhwUzYIF1p0h9pkppXFSbt5bLTElW9b/5UhZ1fi7eJ
 thF9QsBIIKdBwbpFmDUK48oNURwK7Dg=
X-Proofpoint-ORIG-GUID: kcUyDPz-S-_LPeegQLjVmn087GvHSnNs
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b180002 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=693wIOSVd_ZVeExsg24A:9 a=CjuIK1q_8ugA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-GUID: kcUyDPz-S-_LPeegQLjVmn087GvHSnNs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX9sXMneWuJxV1
 Z1nbj3ovojcYPJ02QKHmz5VDQrVrEZAwrsreQoTdF/pyvICXHHVPUEioUntGbKt8RXC3dQv3Du2
 TMSN8uxCPXH4dWWVSNXyIFGGIUash2JB0Ae9XJycy10VryIK2QZPqh3zrIFjxkqNpeUO6YInO9e
 4jiml1Bw0If+y+l9+egs0KJwrTy/wcMM+HzelpUSzp844A0U3R06vFuqrjbDBQyxsHyq2P6lNyP
 QvhOeSMTgk0cIYUSS+Q+EcEGPXAeWZJy5khpnUj1t2wMI33BEXb8ysztan2YeC7RKGAyRNUQ1Bk
 W/jidgoAgV/haMdX71CyzAd8mtE/o7o4KB2GCfVZxP2ZqxLZ6jZ3FacgUSeZN/vpLMPTdSixOWO
 Am//7mK1MRqQlyJDA9kLG2Gk8WZT5oIkJyonN50/+tFRRmsl/xG/RWfEVHuzj4RTKpRaBjj9YZ4
 FgDRoM7qxCHr0QAFOcQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080044

On 26-12-08 12:50:28, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The Google Pixel 3 (blueline) and Pixel 3 XL (crosshatch) downstream
> battery definitions configure the PMI8998 fuel gauge cutoff voltage to
> 3.3 V (qcom,fg-cutoff-voltage = <3300>). Setting
> voltage-min-design-microvolt to 3.6 V causes fuel gauge drivers that
> program cutoff thresholds from simple-battery to prematurely report 0%
> capacity and trigger low-battery shutdown well before the cell is
> drained.
> 
> Update voltage-min-design-microvolt to 3300000 uV on both boards same as
> vendor does. Vendor critical empty voltage is 2.6 V, so we're very safe
> here.
> 
> Fixes: a678adbf2d22 ("arm64: dts: qcom: Add support for Pixel 3 and Pixel 3 XL")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
