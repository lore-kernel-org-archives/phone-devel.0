Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735559;
	b=NsaSksB1CbbETcN2Q7aT/eq8E2m6K8hVDZ+n9GwyrrKT87mqh5adjKCdrAb5QE6xlj19
	 atK9dTDGBppYtGqCMwbCLyRTsPc4oZNNq3zNcizDLcldCbPDOwtY2W8TEqu4/mLdChBPo
	 tZp+vW7nOeDYgG3/ViscfBPYHUMz0z6CtAGYMcoAIcnHUm+GsARAH9/qTgmPWHia8sisN
	 Q9Iw/LcToVyBAILdJ6lKr4/yuO1o02WJ9ysrws0hfY3k5I/3WgD4j37QGLTJ+rygpLaiE
	 4AUPUxeGYQ4GFN/IOoj5Gh2UDzCzZcYa6XHVkKAL7VFkIWooF6V1tiqsuKPJr2P09MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735559;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2M5aNr9JQg+Jbo293JpJ0ZGJxHNsNQUAZZKLc5iheK4=;
	b=x5fOI9xHsV53YzMvX+pm6DIcDxlkE3n2GgXtuRWt8d4saTmmt2gdIGh8uyIbPcbezXrG
	 Tv8M3diMt9vU+Oj16Krku1auopqn8HvEQN44rBNGwGl9DquFDxe6ZkYSJJTfPWGMzEF0K
	 aWYSM8+H3s2MU52mhSllV6wJyzbWiH0SbXFe3XLwNx5TkfZ38i1qeJKRgubXkgfCxbQ/6
	 EauljZfthyEATl1hrIIX1vJ/1SdfmeUcm2MSJxgCzgeugXrIv9V7G//oucUcqzDHtYKVV
	 ECZSTRjfvDtlExkkvVydr2zwp+OoxCzom3fcvA8HA/SJll86akPg1VEpFOfL5yMYwkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Yn/MfNvo";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JEDG8yNV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0539606A31D
	for <phone-devel@vger.kernel.org>; Tue,  8 Dec 2026 13:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0539606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yn/MfNvo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JEDG8yNV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DB58M2434484
	for <phone-devel@vger.kernel.org>; Tue, 8 Dec 2026 13:12:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2M5aNr9JQg+Jbo293JpJ0ZGJ
	xHNsNQUAZZKLc5iheK4=; b=Yn/MfNvonrWNFP2dMM4kJgkorBAyjHhruQbQ3hTp
	9GLAN9bvZV0n5cGJHUUBTi82hlHN0Ykq5U1Fdi6nyI/Fd4M6BTC2sDuWJPihJnW1
	tnAPS3vHCCRsYakewWqGHwYVoKzaj9S1JkOjwm5NAxG45ScfLIZrAiawX+k7ctD7
	iWFLLbZstukodzI98L2Z258FstBgy12l6c74XEj0fXZPzAcR31dvmorxNDv9+JWN
	dLQxtimSFh/fpVRiLLYtbmP3qz3GjS8Ep/lxVPoObmPXCS74yL6CVwKsmTCEcvGr
	ZDNeGlYFm7/sYa5CRGa6Lz1SxregtpfAR1XH8lJfTzbFQw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3es1qs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 08 Dec 2026 13:12:37 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a75bc3bf3so680389085a.0
        for <phone-devel@vger.kernel.org>; Tue, 08 Dec 2026 05:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796735557; x=1797340357; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2M5aNr9JQg+Jbo293JpJ0ZGJxHNsNQUAZZKLc5iheK4=;
        b=JEDG8yNVqjF7vZFMZb4IPG4Gp3GOaGo+d65MxQcXTyOZqcBJzHUqN9RNSxcSRhE78V
         ybm2sPd2CgIWEQhA6kgKMW4YFjXqd5Xi66p9ecqn2Pm3Dw5ykOtzXLjd4svUFJFx/lO6
         feLcpvZfGJDyCkN4zBnlT7Ln2SigDU8IaEuOOm9syvfaGwVLqfU27UGqW24XSVp+NYRW
         OcUeEzPkqjm1C7f8WLIAxYeIahD71T+uIAOuXJBLPrmji0dI4ZrbNiqMw+XfW4A8PdYp
         zH3uBAp3icZY1WF1NWGl7oiMoE7iDihG3sRgA9XQTp87LPmVSe4Q7LJDtN4kse/o8Sb5
         cyPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735557; x=1797340357;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2M5aNr9JQg+Jbo293JpJ0ZGJxHNsNQUAZZKLc5iheK4=;
        b=atMRncVZWCZjrb1Hy4mbgISruulp0UEZ/4zX5MjRT2yvI2niLDcJ6mAf4vUqmQbDRZ
         SfC7tffOVgvELWaO1O/KFoEp59or3+uia90+E3MqRJcsvYFJqiAgrHA7J+sY8z0O6dEx
         OXjUEcZl+tI12Cfy2PzPmr8xbKnA+CpOYZm6cmSiQU78vc/kgW0oVerR/hP4J8ymx1kK
         QbmUiUHneT0PjjBPSazUqtNng9IYS9SxxXIlVMP+fsyZyQqGjGkH1pF3I68yMB/sNpHz
         0CtDm5rG+/YBLPVx1fCV+lltjZfbWhhJjxZ3yovma9GwblAB0kc4rCuga6UPGFBgw6Uk
         viDg==
X-Forwarded-Encrypted: i=1; AL+hErEu1uWsmq75An94w1J9NNW5iGSFUTq8Un4LEKByD3o3zdzjcVo9Su3vdkdIZD/ATqSzcKd/DVDEw8VMRA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/31wbPOFWCJTpoUWgVY2+wumnMcWDoz2FmPgbb20bLiM/MDpS7
	WprLA/Y93RkdH+fQMqBhGPZo+93xFVHvlPrwDebHKojYTA0HnhNRrmyIj+qvCmn+6cSENkxbYsU
	lMNyMG5qOYjIB+T6xG6vgDGSmy4MD1/6+PGpfOHf2uR3SM3zj8QP2xB0G52ywaFpTETSscW0IMg
	==
X-Gm-Gg: AZFdTZeWtZj7H7IGz/bHSPSnHUSD/wqcAfm3XuibXwQRXKQWHSHo5HxtyN0ENQgs4oi
	4GQuSwSw3XSCDrDW+uhBKzaY8c3WF5vBgetRF5zAu8vXGCP0GMSNs8dAVrXF3nGStYbpferTm1X
	ZMFMG8Y/H7j7stfy5brTFas7i/9hSar1eOOr++075B4wBdbt3/VrrEG6qJ8V2ctgUsW5ZUTnOi5
	SIcfJLUNs4dG4IYtGKIcOBdkqsEOyDiio54DtJfo5FIz0xsx5h6fT3Q63NP4LMhqX+xcFWGeklp
	yooMR9hSLCRwyfCoZfBD23jN5PB3kRsXsWMHhquY12fCZtvfCFLVRp1Pw/CXrh1wT80e3dL48DN
	dFl1Idw6A2Pcl82PKL2PYiDY3gxHo8s9QhcKW1LZzo18lUEJQnAUdKPi0KJTq
X-Received: by 2002:a05:620a:4104:b0:93e:6a4b:3ea6 with SMTP id af79cd13be357-94a8279b6a6mr2124763885a.24.1796735556927;
        Tue, 08 Dec 2026 05:12:36 -0800 (PST)
X-Received: by 2002:a05:620a:4104:b0:93e:6a4b:3ea6 with SMTP id af79cd13be357-94a8279b6a6mr2124757485a.24.1796735556107;
        Tue, 08 Dec 2026 05:12:36 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe0f76sm3718746a12.18.2026.12.08.05.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:12:35 -0800 (PST)
Date: Tue, 8 Dec 2026 15:12:33 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
        Joonhoe Kim <26rote@gmail.com>
Subject: Re: [PATCH v5 08/11] arm64: dts: qcom: kaanapali: Add the second DSI
 controller and PHY
Message-ID: <v72bzr54wi5eyzzb3mombhgubepwkr4mg3xamqbagvra4yzpw6@y5yoxkspgk2c>
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-8-144801dfad7f@yahoo.com>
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
In-Reply-To: <20261128-molokai-soc-v5-8-144801dfad7f@yahoo.com>
X-Proofpoint-GUID: zPWc2DTnoGYDEghVIcwcWqks18F8hTA6
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b180245 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=CjxXgO3LAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=mT8GlbVYyMX8hUwtCVsA:9
 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX3dxBLnGdH0Bd
 hln01f48lDS7seF5DMiAb1LUZcgm50Jv3A1hW092QO+M28Ri/o15ThU/ezsGYi5mFwjv/xks5t/
 /sFi2Ljbgz43JykUGOrPunQy6GzHUTI=
X-Proofpoint-ORIG-GUID: zPWc2DTnoGYDEghVIcwcWqks18F8hTA6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfXyF7srpy+e0MW
 UkxnLE7w6Oezfc0jDh4KmtsW83+psP0RFvu16kfAaWlo830sB83rmniuVUsE0TQ6ao/GsQ7rONX
 /vw5r31nJ1QAQYVV3LngXHs2TVMXDINIaRIEkrPZF5zPBmXxvQ5I0j+So7E0jX44P1HqPa900eB
 GsSSoSUjjLefw68Xg+kt+BDdnCrbaQseTwRfmlpJu9JLRG20l6ONQazCys9OT414kQiBnSAE8ve
 mLumNPM4UWzflmBZX9me2E7FAyTRSJ9akfRmZpsyUp3rlqiH7qEwcvHZUIV89gTxenw+s53w96V
 cSYz5KIt7Q+ttaOt2RaD/1p3TKYGvWIdcm7nrYlRU35/VLOPOq0whkBARMuZAbldMeZLbwGv7vd
 67S63vJPDB8EvKmlN+ntTZOudXUfLemtVSm6V9TVpCY8l+ZuiDmBS329wUwl/OS+7X1FbUG/Qhv
 0coSXcMJkFL0CRPquXw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045

On 26-11-28 00:09:28, Venkat Yadlapati wrote:
> Kaanapali has two DSI controllers. Describe DSI1 and its PHY next to
> DSI0, connect it to the INTF2 output of the display processor and feed
> the PHY's byte and pixel clocks to the display clock controller.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
