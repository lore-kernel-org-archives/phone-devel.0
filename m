Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305485;
	b=B37Uv033OIREXc7ijQOz8up88JLUnkavQ7Io3Tl7qLRUHFjzlRHpqG9v3b7b27EVABKr
	 Iuj87bT014B7XB/P3Nse3kxNShZQVFvN1Y06M4OM45oSRoyPaBlvXz9MddDBFQZoyk2XC
	 F/ymFfOjSIcTa2GdTehcXccy945srcXc/jy5qHYOXBUR74zg/uxMdMC84ONAQON4sTmD1
	 rz+cEwY+Loj4GRFpk2qHvcjFIgtlxAhcM72mZawyxXMZhd30Wa2UzNC9dlvyK1SYaQ2Xb
	 0y4y/wCJU1VvapYO6JxLeshY+0a0Uue1BDelc13j/VpH8ZerKHrNTMhR7LgrzuHpU0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305485;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hSAp/31TYmxrX+AROaXiQFdfmQWyd+mB9f0NzOThH+U=;
	b=KvlFbTWehnv5KvcQ/FHFKwK3oRHdt2KEs9DwosJ8KkVpbPrOMualmLEXT+6o/BA8idAU
	 TM+9DoxKzewnUvBZqqa0iZKeFRlyzKcIeom4Lfgm1sdVrvdDDMiK+d5NG6du0F24EEWXj
	 C759AqOXKZ+2k2iOw7W1HNaAj/vf1fANo5twwfTmD3caZl8YRV+HurVUX6VAuOhNgsPQY
	 ya2tjHlZmPJcY2fkF6kyHzXVdTM3oMIMHmhv1mkfQCnS6+FJ0+Ma1BJ8HUb43ZWbfuNHR
	 T+2r0N/TfbqL1MUtJAfQLbp688Sg0Qs/k4k8a33V8jHgaJMIKWvJHRXSnwZwoXP86AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="a/5ysrIf";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gg1QQssh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B74606A32D
	for <phone-devel@vger.kernel.org>; Thu,  3 Dec 2026 13:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B74606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a/5ysrIf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gg1QQssh
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGQrx3103902
	for <phone-devel@vger.kernel.org>; Thu, 3 Dec 2026 13:44:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hSAp/31TYmxrX+AROaXiQFdfmQWyd+mB9f0NzOThH+U=; b=a/5ysrIfu3Xb2y79
	rCmf1H3neVTZ5HqBUpFaO88Of7cKWfAxW3Jop/S+iO2xdVRBfOiWaAGfUby/ET2L
	DHUpHlfMP/mV5+ESeYN+uBY0llcCqSh629ORzi2bnrdpGxOA9F2JVH0asSIz3r6Z
	/oiQK+j58CWG9XdeZds+N8DHd0reEUkHeo8BbS03zba/Z/bj0K0nNXlMr3An6ITQ
	eR5ovUM4oiDdogszT8SOreTetoQzffjCPd9GqbD7n12O+pnLAcBUeB4seV2bjGTf
	HyWlz9TwKuTgvJ8Frs1bZoCkmV4RE9EECk1STJ8dIMRIQFdWpY9cvy5mX6m7igxA
	oBzXJg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28ga21b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 13:44:44 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93edac5877bso224083085a.1
        for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 05:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305483; x=1796910283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hSAp/31TYmxrX+AROaXiQFdfmQWyd+mB9f0NzOThH+U=;
        b=gg1QQsshFKmc1sq/f2VuVMT32j5IwasALLPJNw2uCvdCow/LCgzVzu05/Ivx7yS5Zw
         6cK0cKWG9tUAH34uVsh8d8UoU5veS7BOOBjP9Smx9HiZQv61dC3YXghH6CTZ2Mud3SQI
         ePgbjy1sbQuuyRKI9tV3AJ45koLOUKUJda0b1LZN9VwNU0PuNZIYKXLqtnXxnRygg/9h
         bm6AVv76yzFqKsc3JXWe4fdtp2fkR/4uxskAmy5xY5g41/dp4W6TDpq8X5yF5cceipVO
         osyO4EcIp/zRJOd3EbeQlHSTFCWclzel3sDsDK5bR+wpy7sMRk89VXU52n9PQc6tI6O8
         Z25g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305483; x=1796910283;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hSAp/31TYmxrX+AROaXiQFdfmQWyd+mB9f0NzOThH+U=;
        b=r/vnv3eBLNPPdAVCPFGCC8bxm5duWdTZ+CvYcXmfUmz1H7ewph+TovVHnfpErq6AlP
         naGzjadeSoCnylQahlLkkzYzjYlbGIMhlLpzErnTzqn2TjhpAxTOsN3LcIQA/V/AQqUm
         Nbaf0uFL76rrNOA540tVi+ZyzWHXBGAcat+DsBLpo4V7JcPJy3l1TAKu7i5NMuYT3wyB
         hu3+j/5l4pjVIYA/XQlA+rLcOuNrSjsUeW5Lo3/0DVXsMIpug/sD0TNnjpMN4N2YZOGL
         6MPJ9PotCRVre9p839SpjUA4xT4DOewI4EyBCXkcggGUPYuY+O6FcDW6OR/nZRvj+E6c
         cCXw==
X-Forwarded-Encrypted: i=1; AL+hErFfJZgLHYUJfL/vxjWB2bI3ILZju64z2TtM0OvUg7bK2z0PrrbhRz8r/+abt6Yixz0oVXwF3ifDJFwIHw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/dTNzyzsZC+pkF3yp3AB7ZmGiiIeUhEH+fqpfncGwMWLFNpsBs
	rNXqboNOxNqjpfNHM/xSBZUXJZgLU3s9j+F6JoiB5spI06MqBDCnrqzYTAJpm/rjeqVokGQOZKc
	Nxxf1NiDLDAGG8yGHBKCLdfCSFwZFjV/C+ZNaeWz9UX28+YfYWrsbzi3aaZnb3zzawg==
X-Gm-Gg: AZFdTZfq/GT/+zOGuJqiZ4GrEr+IwQtLuy3d6YDzAiyT/cDszzuWxWOLHU88eq8o1EG
	rOWuF0fEAjb1xVxJR91/+zVLrMNvfCJnCpCJJppVsQUfoGeDEYjpJAGq44iJS1O2lO06GIMhVBM
	1ZxqcWdHkr75SzbiJ2zAxJKHIR5vgenkDwpZVrFZNjNa2JaJdc9xFqFIo6bXWeEDYtN2e+R3Pka
	9qSesK8xcu2J3vwSeQJf/EBNsNnKqzWYYgGIMX6G3dZVQiw90alSFs1ayyuQEr4xD+3l0LgLdHM
	KZJtfZtfRJqeDYQY9AAq71e5fxpI33SxH+1Wf7kJphRcdVtS/M2QJ45t2Rmigg0KuYPq2u22Kqv
	oihbUQAB4biYg0nzFrbMGKDlFWBi5qC9kOpkM0EDh4cigoHDwZlBFw9A440LZkn/DjuM8mQ==
X-Received: by 2002:a05:620a:2315:20b0:945:c5b3:6356 with SMTP id af79cd13be357-94a745a82a0mr265450985a.2.1796305483416;
        Thu, 03 Dec 2026 05:44:43 -0800 (PST)
X-Received: by 2002:a05:620a:2315:20b0:945:c5b3:6356 with SMTP id af79cd13be357-94a745a82a0mr265446685a.2.1796305482940;
        Thu, 03 Dec 2026 05:44:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm17323388a12.18.2026.12.03.05.44.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:44:42 -0800 (PST)
Message-ID: <71c1a404-f66c-45d3-9755-0c6b7faf44a5@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:44:39 +0100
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
Subject: Re: [PATCH 3/6] arm64: dts: qcom: pmi632: Add LCDB regulator node
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Michael McAllister <me@michaelmcallister.org>,
        Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht,
        linux-kernel@vger.kernel.org
References: <20261109221453.658316-1-val@packett.cool>
 <20261109221453.658316-4-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261109221453.658316-4-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: n47B2BvDBK4cZhhXIG2zEOKpowV8xCO3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXxnueq0h/Hw4k
 wiQIrfa7VoSrdMkYWTiayDtcxkgzEfOun/mdtNGgTRkMFiZsFWvCwsIunI7ujghoWyDWuB68nYl
 5+3tCanaWXriFvIa5sr5y8MySwRFROYdC45nQhSBuTAeYbjSqskaU/hJndf7XfhfkpyvjvBs/zh
 8ObujjVWPAqy6IbPvG3HrTVQMRQ7JCMSex4H7s737gCSGJMBBEUlQ7Nh6Y7/ZGgkeW2UWwrTRky
 SrFCc6FmkV29nx3vmSaj9n6/iShewUWPK1Y11wwCuyGcek335SKg5at6DTUjYMGgnPKN9GwAFjq
 VlYvI9xkyiWe5sU48vc4dpgdzfcTIKRr/VKY8prQnpid4MAYJ64IFkDdRJvGAXQXu6oFyATd5xd
 gnrD4YHHInI92FUGyY6RbQsouHtT9mCsYsCs3jE/VsCYwI+/FIzl8lVM+JNyet2AfpSOW3MAVkQ
 JEYlodztkV53RoVgyig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX8FBB4rqriQgh
 fPG0NN/orG5ZQpv5JCDdyr96fpfvJ5Z5rbWnR9Z194+r+1037NgBypNvlSblnmN8Tb/WRiZtuPG
 jlP1PeKr5braSeeYeXOkG9ejNB+phv4=
X-Proofpoint-GUID: n47B2BvDBK4cZhhXIG2zEOKpowV8xCO3
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b11724c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=p79D37Q4YYVdUAewaoMA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/9/26 11:14 PM, Val Packett wrote:
> Describe the LCD bias regulators provided by the PMI632. The ldo/ncp
> nodes are left blank to let the device trees fill in the voltages.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
