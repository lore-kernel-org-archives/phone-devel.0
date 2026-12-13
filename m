Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797121958;
	b=dRgUj43ecipl5pEKcWJGcydFofP0ssGy4iJgr5KZrEzo8ocwuDSRo1C6RF57KIUcTQUj
	 SixKhB+0i4OgaDMIsY3Z0pti5LAqVImiXBb5xX6Z1WHvhnl5R1l24oNOcBDfwWpTlgCL5
	 /tOUltAdeh6YLarYeKsPSYQLAvBrOz9cps9XzrXJSMeGtDBpnGkGBOY9N9acqiSsZNKFI
	 VUqGqW8Zd9ZBqMsnaRXniqvHvTeof7S67ScwcwVcgWPxs0Tp6hisamL7IUdXOGcu2G6rA
	 QB1oK7yH4g9c/30gxohdiv/CTm+aVRflGKkDrRUFYgdfgnuFwSPapDfX4AxpvnZWUfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121958;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U8Q287ljSeFgJv/72JhLHAhfYY1utF+UScmg9l9JbJI=;
	b=ElKJcPRFBYzsGtMwQHhxhG/HUP+ttfDIpajc6aW9Ms0VvesdDALnoaV3TbMd294ocEr3
	 7lB0lBTmNhX8aLgyjwrCnbQXmeHOBx4r8q9hZadJmgU5OtUop22bvOdmImS01mKSSuJAN
	 A9UFFNEcCF25kowHPK9ZW3GHvhu5e4lCMmws+rSztcdjeDUBxgUJU6ekp3HuBqrrJ84VW
	 /BRpKnqauLoqt15Bso+UWspr9Yz9723su6uxiWmFiwsiEHIvOQDPyqR681Wh2/wTvjH9E
	 7XNQafn+eZgmYaTd7x6bh+TYPAM9R20tn12UWJEB9cqpYkblCQJwt2cX5QX9IkjrfXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYc2T95Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kvv1RR7y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59795606A31D
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 00:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59795606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYc2T95Y;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kvv1RR7y
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIar6D2225096
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 00:32:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U8Q287ljSeFgJv/72JhLHAhfYY1utF+UScmg9l9JbJI=; b=pYc2T95YxU6ija4R
	Z4bHmRZ1TPh4QeCzrl+yZx87gW4T6hkSZ6V7jCP0BlUvzpK6TiNcHVk2StXoNd78
	shMumgR3dcwcl29Rww9qu6hxpZoOfPcJbXwp1m4YMJ47wmP5yO+8W7nSA+apPzOD
	wkypElvqfokAQxYrdQzYfifQG+zotU5rZGq87ModT47G+tNEFzb8+P4qJ64HpdSa
	GJWRoJ8JVUebHYZD30JllZXCGOZuFg4INEP4a4UBYvKCwtPXqSqFDc7Zia0G0aaB
	2Q77nOYvRX5R56B746/EqdLyv3QeHG2OzodL4yMVxFqIc83yk1ln1kr5lWUwHtWv
	KALBEQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrhr8p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 00:32:37 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38751f8cc15so3026523eec.1
        for <phone-devel@vger.kernel.org>; Sat, 12 Dec 2026 16:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797121956; x=1797726756; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U8Q287ljSeFgJv/72JhLHAhfYY1utF+UScmg9l9JbJI=;
        b=Kvv1RR7ycUz1Cg/iriQ1kHf2h09GtBer1RuEKjLtREsX3ZJFki8YVB7HgPHyZMQORp
         2Sq4yvpXPk+0EhsqQd8kdodbzCZY613/5TJ+8Et4NUhiHifXWF3ECwNzq0YjbEwsO6/s
         tEZum30A0UldtkY9p7bAejcPSj0WzkKbpYEBt5gvRXjsfKu9MXmwgePGPjuMZI5SQW4P
         qjH4IhxXJqeb68CEQpUgD26+ZMuStgNfMBMmecSvQSTTdSTByEWz8BIovXYCRnGi0Bm5
         VF3E884vtZ0nnZjWoRzHjjmBMKLhFUeEx1cVCCf+m1Aa8XNeqtTCrmFsXUoTDQmD62in
         y1og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121956; x=1797726756;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U8Q287ljSeFgJv/72JhLHAhfYY1utF+UScmg9l9JbJI=;
        b=z4NmNF5NdkmhphB7r12WQJ7hlhODWn2pipefoJv1+4Rw5ERfKKPXFlkNfjDi4hSTGr
         G0H5hB4aqn9/WRS3R45xXF4dzxOyliumYK9RtP53dM3xZdBAhPR2ZQ3ShJhVRATHgcm/
         IZ+FIIMPTyDt7n6vyL5oWKT0MV+RWMqdoZlmQvtWNDpcps9Ub05goF3AyNETAZwjH8L7
         IaxYzVLkYz2mIE9XeeF9UM6Av+V9sd+p0qqKTn+oRubRWxHGKYrFv05EwiR25qRI0U60
         jqD1zRSxsTfjQTecAA2D31K24ZMSU5OTynwBoI+Ej9o3ht1Ut0skzLl4zL4w9GKRRTDt
         KPAw==
X-Forwarded-Encrypted: i=1; AL+hErG6sqvbdGBnPvJEyiaq7IP2nDC+Bia/Y7MYmFn2dMnd6TnAbwSsIYNvfs7sUgXo0+Xkh7puTW5dSsewDw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/e4O37FLkKA7jfzLC3QQ6yDpb270Ws/IpOnn/wepSUNKPjPM2a
	Tt6pshBNXQKucUOeDf292a1zM7lg+ZsowIgjpxSvBOKnl9mxtDsdWZc2eFt+k5FIF9mtetDZYoS
	RZ324gzvYA+9HipJhyvr03Bn8nggN2Dl8dELlQzO6zOl+zlnYPZuD7fL6kLrehWeQZg==
X-Gm-Gg: AZFdTZdraFEJAJr82FOWxzBgjHukW7mvRMheZWLSUfWcqYSYbXzLKDELIoKj07oymr3
	K2gfdQKJ6yfW8OAR2H2tmJ/p9z/5LSv+TBnt4WNrSeLkt+V8vSGhtngn96mrbnDdxYGTNwyimr7
	/FDPwXfZAgNBiyDYRAxtIT8A5RFdqSpS5bPq9eWakjqo6tz224ad7QUYE0gMlhOEijg70l8sjgt
	bWWMDyIwNXhM3AkBozBkNvUxd6qX6J7AHaLYDE4nJ78C5AgBFYVeGCcs8PXgV01ytS1S3uhKO5l
	GAa4W5jAwrnahQ+05EDDBxbhPwnSz2XilBd9p9DzAPDb+u1gUJ31SEY5OEltHoIgkyyfOuyHzQA
	GhKB4f6IQ4Bdlhq3KeFbkHoo7fYjAvIIKuUu8/Y5UGpTLyFX3BOvrSPjpEBBeN9bI+0JyBYrFPV
	H2n3Pv3hjRSgM7FYscaBt5S0bmi6p6+ucsUPLRl7U=
X-Received: by 2002:a05:7301:290b:b0:386:a554:1074 with SMTP id 5a478bee46e88-389f63a9669mr3240983eec.25.1797121955813;
        Sat, 12 Dec 2026 16:32:35 -0800 (PST)
X-Received: by 2002:a05:7301:290b:b0:386:a554:1074 with SMTP id 5a478bee46e88-389f63a9669mr3240956eec.25.1797121955132;
        Sat, 12 Dec 2026 16:32:35 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm13729961eec.25.2026.12.12.16.32.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 16:32:34 -0800 (PST)
Message-ID: <825bceb7-f24f-4097-b697-26fd7df7d1e6@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 16:32:34 -0800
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
Subject: Re: [PATCH] wifi: ath12k: skip hardware rfkill setup on the Xiaomi 13
 Ultra
To: zhongyuan026@gmail.com, Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        phone-devel@vger.kernel.org
References: <20261208-upstream-ishtar-ath12k-v1-1-c884a13a310b@gmail.com>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208-upstream-ishtar-ath12k-v1-1-c884a13a310b@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwMSBTYWx0ZWRfX59dqMpLEVnWU
 jVDHFvgFXGzii3reB6/0sJ0WWxhRrNNyxwMEbo3GLtXj+Y18AdGwEtt6pHA6vWmGvW1D1cGNKN0
 n/se/+Bu68rfcDFfWTXOgZli3U94gBWn7nR/Y1AntYVoqlhy/ylPKbMizDTrC/ODhcHRM+979et
 theGAqRWKif1niUQKcekXiGOsnoT7NsnBUiZtC5j9Rq17jCMB3ditU7I0piEWK1C8TVUONDi6uR
 2FI9xIaa7ciU+WpI8hhafDEvzipWgftXf8LkHhqyFcNayahQ9YBxdCyES4I4Q0GK8KFw0tiBCfg
 Vf++Hzlv6zDW8+Z2ymuATD5zspJG5qS25RFvItkQWH/m1ffmUwp9HL6Tjqrch3fbbEfK4maoPJ+
 dBt4UP4eYvAHpY0wNtJVZ403Z+eSoPaXznmMrQZVM/R4fNKY0yThhQE86PoDbkGVwSEXPQ8WAIF
 V05p+CEA9cw1OLf64gQ==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1de7a5 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=rYHPdDU4gqV2XzmVaxkA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: qk9Rk_IOG1m7Ds5h7W5cbEbc52YyrTO0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwMSBTYWx0ZWRfXx9yd4egok6iS
 5tPDolp6/K6qw/eJY53D/RPrQWd72E5DLDRLsOis7AIEGXZgKTWzRtd/EfmYrujn9wt7ZLO1I+d
 rfKxIld4RsU4RjCsTm35v4gY3loEvv0=
X-Proofpoint-ORIG-GUID: qk9Rk_IOG1m7Ds5h7W5cbEbc52YyrTO0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1011 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130001

On 12/8/2026 10:46 AM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> On the Xiaomi 13 Ultra (SM8550, WCN7850 on PCIe), the WCN7850
> hardware rfkill input reads as "radio off", as on the Microsoft
> Surface machines already in the table, so Wi-Fi stays hard-blocked
> and the interface cannot be brought up:
> 
>   phy0: wlan soft=0 hard=1
> 
> Add the board to the broken rfkill table.
> 
> Tested on the Xiaomi 13 Ultra with next-20261203 and the board device
> tree: without this change the interface is hard-blocked; with it the
> block is gone, and the interface scans and connects to an access
> point.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---
> The board device tree (compatible "xiaomi,ishtar") was applied to the
> qcom tree by Bjorn (commit d8c28a57051b, "arm64: dts: qcom: Add Xiaomi
> 13 Ultra"):
> https://lore.kernel.org/r/20261204-upstream-ishtar-dts-v1-0-b11242304cd1@gmail.com
> 
> Tool use (Documentation/process/generated-content.rst): this one-line
> patch and its description were prepared with an AI coding assistant,
> Claude (claude-opus-5-5), credited in the Assisted-by: tag, which also
> ran the test on the phone. I reviewed the patch and take responsibility
> for it.

you are using outdated information since usage of Assisted-by is obsolete
since commit 1e035297ffda ("docs: remove Assisted-by references")

no need to repost for this -- I'll strip all LLM references from the actual
git commit text when I apply the patch.

> ---
>  drivers/net/wireless/ath/ath12k/core.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
> index 6e0bb1fecc09..bfc0edfc3257 100644
> --- a/drivers/net/wireless/ath/ath12k/core.c
> +++ b/drivers/net/wireless/ath/ath12k/core.c
> @@ -87,6 +87,7 @@ static const struct ath12k_core_broken_rfkill_table {
>  	{ ATH12K_HW_WCN7850_HW20, "microsoft,denali" },
>  	{ ATH12K_HW_WCN7850_HW20, "microsoft,romulus13" },
>  	{ ATH12K_HW_WCN7850_HW20, "microsoft,romulus15" },
> +	{ ATH12K_HW_WCN7850_HW20, "xiaomi,ishtar" },
>  	{ /* Sentinel */ }
>  };
>  
> 
> ---
> base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
> change-id: 20261204-upstream-ishtar-ath12k-7cd165c6fa95
> 
> Best regards,
> --  
> Zhongyuan Zhang <zhongyuan026@gmail.com>

