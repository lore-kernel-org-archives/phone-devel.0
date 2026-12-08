Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735511;
	b=JLxW2SU6eg09MjaeCaRTLWWY0JH4ywMPZCifUz3BFViy5xQmnuD3j0bJ5n9nGy6Ig/8J
	 Apx7e8rpTQgwhOHpbvR8Wp8WqB/aPQEwWLRlLo+F1YNQc75/8ZtQk9o4TZq4LRK8yBZig
	 07AiCXMdADfhTS6FoCT8keXI4mu4prNudLR1B0HUTIYf1/FUkDk92Tka9+vVjwGF6ZAY7
	 Z9k9mOFrNQjL+9Wyq2oL9sc8OGMUfCWj0bH90AOko7qAY9HhjbRTdU5VSJVZnK9V+kRoo
	 2jGuTwDecJy2cWJam22gQsBGFS5R8U9XDC6hvxy43et5BhyGRRY5M2pMs9ztRhBS0cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dj91Otf3GcpqoaZMxcF3oBnHnS4+XJB6bawAjN1lA0Y=;
	b=OmVwysV6C10H4oldW3YNlH/GShhKGApEoA23TPscpKes+7AI3JHruSdH/FOklvFg9C9Y
	 Re7db7mbal6SrBjaUO/bHjt5ya4JJaQJkxRWFfPaXMucf4Y3iogMo5BF/tdfeICGIPant
	 mqVicSJjBd8aEBAQHLzgq+7mc3p8D9iN5XjoOwdAcrKpQsrPwUmV196jN8+m+bMUDy5TA
	 m753AAOBJ6E/qTOCN4xUYlSztj4gybjEtFwuKEc870w7O+pzyMsOYO5ToLXDrCNsFkf2L
	 Zf6FF/1Q+Un+KlIpBHV93D37f30MXYgOnrPCVQXoN0ZxeqIT6zjsCzc9U1tyNIxMt2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="S9I3oq/X";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SNkw0fu/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A5C606A33B
	for <phone-devel@vger.kernel.org>; Tue,  8 Dec 2026 13:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A5C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S9I3oq/X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SNkw0fu/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBmMA228903
	for <phone-devel@vger.kernel.org>; Tue, 8 Dec 2026 13:11:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=dj91Otf3GcpqoaZMxcF3oBnH
	nS4+XJB6bawAjN1lA0Y=; b=S9I3oq/Xyutptvg6TaRZ3Zox8JrZ+R/L/Z1RSHmE
	2wWhzvtk3hYrWtFcGWffP1fA/aSZVoAyCHwNKuoP+/ckH/admud4DYZC9Zh5SJ+r
	6q5EptoCVC0XbGPxvTSeD/goXQ/7jEupb7HvQ+na17r605GrGtO1G49nqeBgDzwz
	ZOxaYBmZYH11S8W0Hhi+t4wY4tpPO6xeaMvEhRsfMroxfnd9jsr5JvS3N3XrR6Ua
	QaxGTTYGI+OqoeS/AFc5axWUHdSak/srnOe7c0BYvBCSE2cW5yE9ZIMDLBOhlvhz
	jt82SRn/bkO6PISEBfLL/6SJj6VwMVHtQzIAucygFUOKUg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3bqhj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Tue, 08 Dec 2026 13:11:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso646735585a.1
        for <phone-devel@vger.kernel.org>; Tue, 08 Dec 2026 05:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796735483; x=1797340283; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dj91Otf3GcpqoaZMxcF3oBnHnS4+XJB6bawAjN1lA0Y=;
        b=SNkw0fu/i0cGvdx3siPPHRsWTs4OdXsxm9CbznJgECzH9kyNDPNB9p0NPYvbL7fze9
         hfw91xnNe0TmDJbSBIf5aKVfUAC7iI0hFivIBHQxfT0mK6GKKMIBk9uRQTSLjekBZPvH
         J5H9MHaYjpijqKszdPn1Eg1lxd+GzdnzGk8IOjA226Ws84ZrLQhjBblStzNOEVivAHoc
         Vxx/UXvwAl6MH0+R3hKr/2KUGk+355PiUidRgx4M29uDGa2ui6MVvMEjULpdwijeGt/m
         5h2gaRV0rC+LeetQw+J25txvoK2tReuJwTBnVFJfYn6qMm1tlDLWzF8EcTG9/wbOXSaS
         sTRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735483; x=1797340283;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dj91Otf3GcpqoaZMxcF3oBnHnS4+XJB6bawAjN1lA0Y=;
        b=g5n8aTn81gzShrlgp4VXiS7PtG1r9Wjf3qHbAxyEchKNAtaydcM1kEWBt4Y/din8Ot
         yyo+iZGRPKUPI+rxT2ip4y/xwY4/OjIUg7qCA6bdCjwI0Di2G4JgdvyLS8xJPjYDe8Cc
         8oUoKmCSoiqP9XUvfRaOJ1cKSzz3HpLHsHgS/ywxfeunJfo/LzcguR4e9ixKSgDipfEL
         BNbdPvqsaKVdB0MM/c0D98zfr9CGjpEfUayuk3rwkpnwXVD+UUrsQq0utpD1E4A6PHe3
         77Eu5s8HrMZAgBKm41SNmunwn4Ic/abge6BTvF+JAtPnE+MBA8ZYB4IgsgHZXsOo9S/O
         BkQw==
X-Forwarded-Encrypted: i=1; AL+hErGGKbT6I6KoyEu0SGRfeX7KBRSzMi6wWlafXeE5RhpjsPmEuuoUKCIWzZvINlxKhi2y1074jGadu4WJfg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9BLYo3XJR5rCoOBI1hTD3ZuyV+6Kf2mc2aetvRKFi2VFqfP/ZV
	gu+oh8tnbfwnRd7E+V6kS7lxj/QjVnvd/kOqdefSdlr8MUr/3Sx0d+NbURylFnJ1ftEWlcrNCOt
	kX0sUhggcceqxNX2cfRGUueOeqfocjFEuoI/dbqOexIiQFv/LMRQZd/hhvznOFcJ4Xw==
X-Gm-Gg: AZFdTZfFDeikERMwWr/K3yFS3uNX1N0KD9St41od+RcP+LNAIoFRhdgiytV5mOHqyVI
	2Igs/B2F1ykmL+1Wn2P9r5vUjNKD6DRFyPk08nj6TEiEqjkVs+3jlM5IClVCLyHsv6tX9Pv+nwq
	v4uqKnegrsTZ0obX8DINUs/3ROvBnxyj0vPG1DZo3UwBIiii95o/RWhDB26F6KDz8nzqFutBQPE
	QiaMZLkmfSf77qWzkWVPbFt5Pf/gYI0NREDbChqYNzJFf6+iWr/2E9MAJQRNEvHZCWnAuwJ+wbM
	NLWI8dAnnmhg/ZnVSaY/V1vC07aBPfwE5lCrlyUsApW6aLcfXE2nthPmcvmbQwMcPLlV1p+gwY4
	Rvx9JpZDmRk9ChRbqPqXp+A+yl6Kup2/JntF06+KrrErPEJYbgAXMxxmkVkkonA==
X-Received: by 2002:a05:620a:6407:b0:93e:c12c:43ff with SMTP id af79cd13be357-94a82f4abe5mr1969609585a.76.1796735482594;
        Tue, 08 Dec 2026 05:11:22 -0800 (PST)
X-Received: by 2002:a05:620a:6407:b0:93e:c12c:43ff with SMTP id af79cd13be357-94a82f4abe5mr1969601885a.76.1796735481666;
        Tue, 08 Dec 2026 05:11:21 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07f6cb4asm29242085e9.4.2026.12.08.05.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:11:20 -0800 (PST)
Date: Tue, 8 Dec 2026 15:11:18 +0200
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
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v5 01/11] soc: qcom: socinfo: Define the SM8845 SoC ID
Message-ID: <ogflcgcvl4up6yq4zy5rpdm67tpapb2qugce6bzmoisobythyh@bcwbjywg2ozi>
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-1-144801dfad7f@yahoo.com>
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
In-Reply-To: <20261128-molokai-soc-v5-1-144801dfad7f@yahoo.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX5LMstr5AEHnx
 Q5Cyirx/7e6Oyh0+h8DZOPce+Dh+MBWHWsEwNB3o60jJGMd0fSkEyUW8UwXFaCBwIeItUyGJ0DN
 TkqrD7bDcwVrpbW99hFrDkNENz4dESsvbfB+V1Z/ndLjHIuXCUJuMJVGIBs+NDPykROmwoN8Q4J
 BZO998Ic38QRbktpEmcxekb087howfJC46b8o5ifz5ZbYeZTw7k5nWbUVWj8or7yGZWcBkaDjWO
 Of4F7BvtaC6GUHmICAAmozMmIMX1eY9PTryzwX6AT/G8FuE3wIL3HtvXn9OM7PRTSvxYylND9xu
 QuPTAqTSEgrYiPhP8ZdFRho8/OlPhTuVK0LFnSO61kchTclF8zsGIab+sCrsVsE69/GbiHeiDnW
 rtooksG6AlWxXxKMOFGAEJ9+TBZbPjiqasN3HYyw0ikD+09RFrtXFa88M1AioEgR6xCNKxEIkG/
 CX56HhAnP0/08ALDDAA==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b180213 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=mnGMehLTTnrgF2KkVicA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: E7X27-I2vNNVnLvYONQkld-YshR7_Pn0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX6EDvqEvmJgNP
 bsHRUMjfSDjiuse/yuKZURTwPT3TJ6TeCTN8ahFLXV6tUrCNl6XGKUsLL2i+0RWYaDiDkgK6/2A
 NaYt04kaKqbgTnBQ8qYYutEFHaKNp2Y=
X-Proofpoint-GUID: E7X27-I2vNNVnLvYONQkld-YshR7_Pn0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045

On 26-11-28 00:09:21, Venkat Yadlapati wrote:
> Add the ID of the Qualcomm SM8845 (Molokai), a variant of the SM8850
> (Kaanapali), as the Motorola Signature reports it in SMEM. socinfo uses
> it to report the SoC by name.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
