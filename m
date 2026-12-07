Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636668;
	b=i5UCr6mv4bTNG+RedY+pZkpG3grUBfjKkTREplcUGaQIxUqUWofztuyI8LO3KgYRHmqv
	 rdNQ3H1ZcWT92hAM7WsPQNA3/PZKMyw/IyyxhyLZE0fwRIQjrwL3cnin5aFR0HBpZxWUD
	 3bcMp51sGOGiXNkANBiF5GuvKX47NtMK/7IBvilaGfL52foFERaUKpix/BFCZFNjktLjJ
	 /P/X8BUTyxAxCjCWCdrRswvcpEjK+kLfHiYNQ6LK9N2yfxMMc0ytmk21ZBYfyXaoFNSUV
	 GbvJzH3tDlMRmCv6WbcNEnFsXnN2rCdwVYEDWBvCSh928H0Rry/TGJLYw+kMNLbwaQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636668;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=;
	b=4i4CbSoQg8ofRKXPnpn1MgVuQTVrWbzm03kUAMiVn/4mq2Dwl0n3NnlblhfOnYYM3pMw
	 pTCFv4N4NMfZ/t0LQ7urlBx6M7+GdoXJVUfviLiej6UUCzBwzK+cfVt80KzD1gUOv/WCW
	 DBkO9Y87mOmqlfv1XwU0gu4rYnVZYr9L+Sp7xQoO6DdHkCGamPPVnEFYG4d8wKk7z6Y53
	 drbPVTZkg2BRZk7QbUsgN9L2NVJHJ/5FCYcX+UcCpH3a7xR/+IT3/ByzuPIV9KSxZG1ic
	 mehM57RrtC9GX5w7UY0XajlfX3n4PlF9u+3Od7FbADOCkw86DL8W91wrhPNlKxQzqLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jckb3NNB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MNSXjYO1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFFA606A330
	for <phone-devel@vger.kernel.org>; Mon,  7 Dec 2026 09:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABFFA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jckb3NNB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MNSXjYO1
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jueG2933044
	for <phone-devel@vger.kernel.org>; Mon, 7 Dec 2026 09:44:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=; b=jckb3NNBldMEj7Io
	UU0xVKxjzH49Uv2xBBF0kNTumqcXKMQYWA1JTlfveuTaRRzqILdKV7qkqxyGKEH7
	MNhrHVkCS227xdJOdhH9vkQP/RkWioIw/Pfy0fGUJMGmsdniGz9uwB07+jOAB1OC
	WMB5+zcYkueqa90NFxq74/M9ay2RZe61/A7ZBpg0Z3DHBLKf0c9Ofgvlg1wdnKl1
	vM4W4e2a0b7JI5fWs6hqfkvybNXPQ/yRd96RbI21n4s5PSebvJZEZGbsC5cOJ4Du
	0D+lOsW+rlelM75NcNaD6+M8US+5kGZqi+ZOPlQi0C0sRSrFFIlHpP55vax6Qzkc
	Zq4VXw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc6vxk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 07 Dec 2026 09:44:26 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso5763201cf.0
        for <phone-devel@vger.kernel.org>; Mon, 07 Dec 2026 01:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636664; x=1797241464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=;
        b=MNSXjYO1dupIfp0/lQ69p8PJTXQc0DKkD44YSFDs6VfW7KlEriZ40hB3S6PqC6TeJ5
         TSUVB36aGJ1NX5ajlesQDB/13Fvw9jY+FwFXSv2IPpEvjH0gHmipxR5C29dLpdmTsf29
         CqF/egOvTRoMtplohFWoBf5uxZtzspMyquvF2lpyRxkAo2c+QHAWXt4g7gVKdj6QocU3
         X+/+xdNzRXKUGVvayXfK1olmxpnHUOzXYNnM9+IDfjwVJMnkBLZ+7Zg4M8oS42E4KykF
         sQ9qC3A4u6BkNwfJLAYXlI/n/xsbn2RVPtmFqAorRzRSIqPQk4Q0u0Pi9gCSJVxRQFuw
         tAvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636664; x=1797241464;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=;
        b=x65Wi3RurnvKfRxFEghyc+LYsklXb4TQ1WpojE2oTrlDXsZ5N28x117Lrlor7aPzQA
         Lh1zYoVDI0gN/D5AfqvCjXVi8YsNDsmOqY0Y+GvdWrGthfdnzINBB1jn9WFOn2cJzSJz
         8GfUfknsA77+dfNjO/5GrV7nDR2y9kwWFsRrsXYzIQEfGKzcuovju4BDx1YcogmSMvzQ
         oaDwB2LTV9g5QGU4+6Xbd+sc0L2GXAsZjS6gtJF1RZ3tJ/+/sHs7Kg6hWxxyWvzGuERw
         3KEjEjocBhenhccqDelXx0ZahhiSpuowuBn2wSmphbWvNB742lkN1IM42b0KqYhaTufX
         KnBA==
X-Forwarded-Encrypted: i=1; AL+hErGtS7H4TCJji4pFMvW3GWNqsQ2Mx14wiOx1pjBxzJ56L5IebxyzrtLBfDc9n3BUA9vHUOw9n+4ncPPDCw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/+B2TGKR5U/LAcm2R9KOiMwTQRP0kkJEHJCgU7GBijKLj5za26
	YzozyMGCjcoxm/FEgcrQZ/P2Vysm6d3PKjOjnGCLvATg5MfzXrkp6EE8gUZL5rjIqzjXJsPOUXx
	G+bam/KUbFm46I1+iJd/yUUdnV05XuhRh0zUNd4SYOtXY7ctytpwLCkEwsrcpLYNF7A==
X-Gm-Gg: AZFdTZcT/yENldAo0qwDhwQIGrRSULrGUNt1vvAj+BFtNopW7ESBIlsMnOTkEtu8gjO
	Pl5w2hL4McbI1kiPjioZc/6AC98Zg7pmaUqOSR05Rqu0/GEyXUK6AIQ0HnOo1VYET19OxSIs2h2
	aNs5WusT0SI4y77pMwZVUxWU4/G/46DEn2DrSGpXvOmK7NXBYgQhFgA39AbxuaFhaOV+9k4jeQo
	j5P+cAee6z3uEv+H5tseyECgJov811oUp4pEg3c6vGfgR0XdrkG+yeFcbiHfV6H1AXSxLgIv0qP
	QHiKTbakLYoPG7lxHyuSR3cbI8XbwoiP9Trv/00C6t1mUlAgjtmOkvrXDBSPtqbRle8j04wy+XS
	wSMO6ZMo3wJhHYJAupy52qTlpoGV86kzXhCHw25H/d8DD3wj6yhr1OWPviIhcI1bsvuBgdA==
X-Received: by 2002:a05:620a:541a:10b0:949:436e:45f1 with SMTP id af79cd13be357-94a8e14639amr1195527585a.0.1796636664529;
        Mon, 07 Dec 2026 01:44:24 -0800 (PST)
X-Received: by 2002:a05:620a:541a:10b0:949:436e:45f1 with SMTP id af79cd13be357-94a8e14639amr1195524485a.0.1796636664050;
        Mon, 07 Dec 2026 01:44:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3821basm411451866b.30.2026.12.07.01.44.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:44:23 -0800 (PST)
Message-ID: <eda7ad25-9679-4833-aecf-af7ebb75b04a@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:44:18 +0100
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
Subject: Re: [PATCH v4 2/3] remoteproc: qcom_q6v5_mss: Publish socinfo for
 Pixel modems
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261203-modemsmem-v4-0-49279fa61909@ixit.cz>
 <20261203-modemsmem-v4-2-49279fa61909@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-modemsmem-v4-2-49279fa61909@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX9Hwr+Pn4irjh
 i5wCh1VnQw/Z9m/GwwononI2bLnmpdBzXE5K4eMLEDcY/NCjs3cysxZmv8ym9wAV1SWZKCgdyBO
 kq7DkrdotYGYWSN41Rz+dk8Gw+ErwBI=
X-Proofpoint-ORIG-GUID: 2zD6LT--TJzkrOdROjX9DurJ3evJJDMG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX49KKEZLxHuVq
 5tI2wloHOrw/h6o6difwy0HyILThn6xHlkrPnyJssfb9e/F4hdYwImyJ8QapJcZiwGlxJu05tBF
 GthRyuNnFp8Hmc+3QKqraisQYxv4vEtRajh66P9+DtfARb/1HoE2Vn/wYoDWofhOHDxtRkb3JaQ
 ybmbubN6zIC8eviGYntF0qhy0myfvCLkJhqI7dbetn0iCAjWCOh0MNzmQzNI2+63nSdwexMp45J
 t51XnkeEuyubb13Y+tjIoMUL702BhZOR4Xi2wYkGvZdn5EfGbpxQ2mWQNxD0tKcuMSLdJTLFQ7q
 xgG2dFiZ0K5/YFkEkFpkU61WrtfboqBg1RZM2/dR02dxbwDZSy1YgU6r0zirH24h9uBWMcEmJwE
 au9/ZFCBHrwpD8m7GYrglpykezMBiv0ShL1mXy1tobwt/gj2viMRRJQtc4xjnwpxvp1NNM/GxZp
 aK+b49BE/y2NYCoNTOQ==
X-Proofpoint-GUID: 2zD6LT--TJzkrOdROjX9DurJ3evJJDMG
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b167ffa cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=5DQ7ndiF4k4S2Tq0LCEA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070028

On 12/3/26 8:53 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The modem firmware on Google Pixel boards (Pixel 3 through Pixel 5a)
> reads the SoC platform type, subtype and revision from the first
> vendor-reserved SMEM item (item 134) when it boots, and refuses to
> come up unless the application processor has filled it in.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
