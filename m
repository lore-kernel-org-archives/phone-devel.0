Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252053;
	b=VmIt1UX6rksEno/y7eajgpQtMe2h0j3tdaqspk3UuUs3DcnhzAqpR80hKw/JUA+XdM9g
	 VyLk500byPC5Ob6I0/sGf63xbqW55bAe+h/VWlRXYDDjk3LZT/X8wcWJcZ0JlGnOXeHdG
	 cQS1bkfXu0KlP+qH8MWx1lVXMG94XsxBQGlR9FD19EUrXsEusQ00tXfdbmcfd+fXX5gvC
	 gZqCMdQDF107m9W06h/OGLYPrX8UZjSVzCcErd1nsxdHBj0X6aU4DGWBgr4KiUV7cI0KG
	 +Q0443NVWYqN9YT8AvFZYfyJj7nK+O7M5N5/I36gVDWIlkPSHqpPKaUV/xlqP9NQsnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252053;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2cIKu2w8otl3iIvpWlBHpbN4c4fwTDRkzOoz8wtCzGo=;
	b=ZH66ZOibm6s/1aOKdflHvEIfXo68i47bw9iZApMyerdLq+C1nqZ6YuAos73nnFe4FTsn
	 83IbjHIo8zB3Lt+ojMnVQv4AUP5LFKWb/tfFeHlvUl73wYWgk1qfKClPsIu+hP5juTLvQ
	 KxIrit6Z+drfl/8wIKks1f7+0oBTID68DAKHNCN4OlmV0SGUg5tLieTnheUS78lWZ+K0L
	 X8gDdyzeXSxpIg/INjkIrDl2GVtm9LiUu4wGEScOFuyEDiu7oFOEPx/T+9a0EVwVjr/3w
	 Su8kBvHdq3zgxnry0FuyMEX93Pl+nr5pONhDG7tC6ZQNrK9GgLP/8rHRao/pmyjOSzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W6YyFUA4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jb+q+OWB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AC1606A31D
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 12:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30AC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W6YyFUA4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jb+q+OWB
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHHCf1994972
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 12:40:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2cIKu2w8otl3iIvpWlBHpbN4
	c4fwTDRkzOoz8wtCzGo=; b=W6YyFUA4sk6mtEotTex8vDZoYRxXQDdIhHCyzz0z
	OzOQ0qra7GMYBnVsWltJYsp5uJWLq/HqRoirAzwLCMxnBBLPxKIAvEzCXjWxhk16
	nT21FYgl2IDIlSJsLpG7lGAt9LqZHT87ywtgdURf4/FWrhrgrEy7oGxugK/Vac90
	/vWpMq0onvpYX785icOvbz/hUSpGzLzWYuhGsurU50yw9Hm5eQH9xwA93+grNO3j
	etCs+nr0ro9IZxEh4Zv0ZdZRQKxyVMK/8fDWSP5xOFG/ntwrtazPz8HCFFuEtF4e
	NZyiGT0HjhvDqIs6ftyYR1h2gSmjuvys0jG8KKdDZ3UAKw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw10x2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 12:40:52 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55f803d850aso21504481cf.2
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 04:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797252051; x=1797856851; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2cIKu2w8otl3iIvpWlBHpbN4c4fwTDRkzOoz8wtCzGo=;
        b=jb+q+OWBN3bf/GAvUEF4Yxj4s3pX91/SkZRrp8XfjrAn9IaNX0lsbQjSLbIjFrEstz
         y+8BDAOwfig7RhptUkuorrMyxdjQzLu325HUQ7f1DwIKp6/JrXPUPUn+sNyHqkgC9Kfi
         Gr4xXKhhO+hOfyNQr8A+d7E0ShLzED99d9Lic8zuHo6SaGMcta2qNRXI8juBJJ4W3Ktt
         kffHsV+NU+2Q2sVsgxMAPaQmLrVkVuwEHMXf1wearkWvhjsm7rX3U9yKjwMj1UwYXomq
         +7uJvdshAVYWJgrX0vG9++tyeQo/qvE58e7CaGEZrqmTMsZo/EdDiV+h7KGoRC6x1lGw
         HSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252051; x=1797856851;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2cIKu2w8otl3iIvpWlBHpbN4c4fwTDRkzOoz8wtCzGo=;
        b=Jr4+bGieO6QsCUpQ2k+XdUygznD7yRjpVBoGZuA94N7VT7RDVu7e87fVIWASuP8V0m
         x788kBxSkcX52dIRIrtfiF5qej7sWZ1YFVx7RzL6tyI5+tVOsp57VGOVii6GBpuGjenN
         TyMlMBemc6yZk26mQGnLtpl0gI9sAT1Ow9St9fOe8Zc6we2ai3FLtwuEkYpJEqTL7yT2
         zFSHzIJqpjqP9OVjVVZF3zj9Sbsixa0yg56O+R719GPCvFJbIOg7geUOpLPtBat8kh/+
         5k66nn+I8rDQXVmDex0nDcQ+ZOO7fa/9P+jLfzaLqVDRe0h+RXqq6dPys0lhuAjtihFS
         NtmA==
X-Forwarded-Encrypted: i=1; AL+hErGUJyoxhB8z1bPOkSInB5CovQ7ow94hZI8yfzh8BoJ2GfqtXcPhfRNlfPFgcapwveaAiZtV7E9gId6lug==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ae3QkFPiWhKEXyYQcteCm54wfqLDCk/aP22uavKk8eVTz8Zu6
	5xuKaP72z0Jn7TeNnycrwCOGYCh0xLsgptaT1L6HzlcFIchsXlumcVUnLk+O0LHsBfsoxg5/HIH
	2/zp9206N4oOmS2p2njEu0uaEn7kOjoTSeyCXVzQRxyLUOsHSNLXo9oUrxf4IdJRehQ==
X-Gm-Gg: AZFdTZde3xiJq/mog7XjfqWSsqnMLKNd3w2Ac2q9Jm/w1kxokKAwgzHUAPrlAHpcMCl
	EpkpkPgzFAmcXybuVaajqvfzJ56wqGqVykl0j/IZAbpkbEyfQQYVdDt3S2qhF1NQyCVzaaLsXLu
	kai/o2s6F8/cxueTOSj3Cho6zeIO00tA+yQ9REcrViIovY9R/CqJFKHm3Vd7a60DVkVfkqoo91b
	QUMyHCewNz07wzWXOsZEz4R1qqTItG/XA7EsFPh1akTffl6kjKzPmBG05gQpt0+uyqnHioaD6LY
	GRdbuoq5+4dWYDwdsKHBGUHzP1KVod65x5Mg/dlMOdUQryER7itRxfNYtgPgDrFNj/G0DRF0kpM
	5YNsDd7yUETEA9QWW0RKuopSAdbyfEcop1ZXDQ1wBVNriWMZo665VKbEu9Vtp4UgVAqHhBqKutQ
	==
X-Received: by 2002:a05:622a:553:b0:55e:84b6:bb3 with SMTP id d75a77b69052e-55ea9db5a10mr120434501cf.73.1797252051344;
        Mon, 14 Dec 2026 04:40:51 -0800 (PST)
X-Received: by 2002:a05:622a:553:b0:55e:84b6:bb3 with SMTP id d75a77b69052e-55ea9db5a10mr120434001cf.73.1797252050625;
        Mon, 14 Dec 2026 04:40:50 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181af6csm168294066b.85.2026.12.14.04.40.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:40:50 -0800 (PST)
Date: Mon, 14 Dec 2026 14:40:47 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-oneplus: Link fuel gauge to
 charger
Message-ID: <v7xcnji4aimatnvfdv4hjtvrpbjtpn7az322af3j53rhmfohxl@wbhczixuj5qs>
References: <20261212-oneplus-link-bq-fg-v1-1-e76962a874f0@ixit.cz>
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
In-Reply-To: <20261212-oneplus-link-bq-fg-v1-1-e76962a874f0@ixit.cz>
X-Proofpoint-GUID: OJD6jYtq1n9Jm6GUNsbDlnv5scbqr6R7
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fe3d4 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=h__SCRM5TUCB95uG5kMA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: OJD6jYtq1n9Jm6GUNsbDlnv5scbqr6R7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXzdU8OitHsyJv
 1UFOrWRfkp1Y190fbWcWyagc4dYfFBeRkBD8a5GcIo1/wgOPhBMsjaKRfYx4fN/NakqfZXsGqEI
 3U3ATIBb6dqKT3fXBThijxHD17KRGDYPD27BGzFXDTjGHSYgK/aVEDHxu0SEwo6Mwf4HchGMPEF
 5jCn0Fd5vKCoGpPuxnhofb8owZZHG06/un5t0DX56FdqEOlBLKfpWJhhAzXo/79rbFVhFWKr10d
 rBynLjq2Vlj3EbUOaZp+f8sVwC57Ksk6l1EIDa/On3M0whPjqWf5htWdPdQ270g5NNIvyIGY1pD
 KwKA9hZku24XMHkBalhl6RSHrNqQg4qGg/gS6Icpx3XfHgCSL87hayOWXAaTXJWktSnp26+Cu7Q
 CEgsAnrILrBeVPbPmVnko1BFyY2u8H3pk7E6NNoXzth9WxVI9iorxEjayJjknapzC5E9jBmQxDg
 q6ViLvI28qUcQ2+64eg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX1CPtniRIhckY
 2QLdCe9DJ5WFkP06zgPRsi1yOZTNIbzTosyywvm/7jDsUxXV4PtowncY2XlkvkdUQdtE4cIo3Uy
 JiICDnPbhEiCOSittcldXO9tQ/eq+BA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-12 23:43:16, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Reference charger on the bq27441 fuel gauge node so OnePlus 6 / 6T
> receive external power change notifications from the charger.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
