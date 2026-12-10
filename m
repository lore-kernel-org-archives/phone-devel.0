Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916807;
	b=FBla/o/MacA3tjNy/WpNy6NuZ4/jeZ4eOviR4oP9YUU68Fk0b/ocb37PxhzeClF0Bkev
	 6U/FH6/3l4w7fYm5GcyWQqQRO6JX+26m4KEIQk2RqWw7kkQdgrLTR//t1KZ4ktrsn2EyN
	 RbHncfL0uqAvNq+wemkWjuAJtIGK/WZOOEm+raiOOgPjpE/K+ct1MQK2rx9Dqu34TQEki
	 nGJXOVkNOQyRHMPBsg5vwNJxjvGzu9lwQ/hhepsK0FP4wxgIiNyUMEG7q9ELUc3U3wyiO
	 gcpVICn75HKtp+B3nkzZxp3ae8xkRGOZAmXjlaP1lNI09rfGVx2FOfxXmmG1lUk+Idw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U3OpuYsOS5H1q9iIaIuQ0B6okhdS6gJY16VA6uNjMys=;
	b=aYrefouCz+8/7rkFcY2O5K05AHKQWUtLv2R3fl08Rm2ru+ME2njXN/253Rn+xeh4W55h
	 Jt1/qdjCiBXsgMakHbe9mFekn4nyOEBntN2jGdaTDPbOdOkyUOft6qz26o3tM3bs2FibJ
	 R/vDpjlSCRQjjGYzte7FFU1s2MH2rDyQiwF0XnQXsKyEeCqX9K+o1RDVIADqBOFMroiqi
	 i7odkXIydGc3VGZLZYtpWyz9oPO0Sx6WD/tZDFMxKoPrkJUydQG7XY3oWO1xl1Lq+T8ch
	 iVzqJcN+XKQO80Slxv+tHKKEbWlzvKfOULXtlQM0iny++TTW1uLvZk+S+xz23BabVgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uz6P8DT7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=byz3pxxB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF2DD606A31A
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF2DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uz6P8DT7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=byz3pxxB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEWZx33227372
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:33:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U3OpuYsOS5H1q9iIaIuQ0B6okhdS6gJY16VA6uNjMys=; b=Uz6P8DT7oC0b9tKK
	xeVg8GJkMzHmGvqBsy3+Dj4Md909LVoMnWG3KxSuMG5PnyKLWjpTANY7tOR4M/12
	xQRJ8YJ+eFsLBhHUYPLj0oFKTT0lmGPRNk/BTP18sPGlPUFu+6MLEDzIkj7EIxbY
	K3lGzvInPUpfBqQVtti0ex+HAj1lEyMlAFgISOkqp195v081s0wu3WixQzISZGCM
	KpSLzlYu5MdmPTxFlRbu00H/jhh2rF6zTOXHMnXVWqDZ1wjN116HCKNnvdTeq3rB
	QYrmNFCQmg6mQZauR/ItSvFOBV3p7Lf0kKMk4X1WBgG1kROb9OgH+v5CT8RhgmDB
	3ydHGw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg89fp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:33:25 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f042bf706eso142802e0c.0
        for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 07:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916805; x=1797521605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U3OpuYsOS5H1q9iIaIuQ0B6okhdS6gJY16VA6uNjMys=;
        b=byz3pxxBZDNlzw03IjEwGJisjIkE4eRf0m79fGuhUkvhYFueCwflI/a9ofgYS4TnCF
         N7wvlMVdHACfmJo6vjFRAUZcnum3t1GTquqwup0/iCZvCVeom0I/CfUrxVasAVpnUEah
         bfRo6zfiROMVuy1tLRgK1BGHHqwOQ8BaNr2PBvpk48dLFTKK/grySb3wMGTo8NXdcx2M
         4iLQ94VsGg5QrzzDIgC7PhnfPxwU3nTYDXlqZnGvnxSM9H8PeRHX058tUvQTggY46ZjE
         7T8/2PzYCUnewNj7THgpo587daxqz+osm57ZViOX/PAywIvo2W8kI63L7pWUIPITSuZl
         50/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916805; x=1797521605;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U3OpuYsOS5H1q9iIaIuQ0B6okhdS6gJY16VA6uNjMys=;
        b=NSaEpEdZvwU5wBSfY+Da4feUsivm7BD2vj8ilWsvBoIsZPQ0F6U8u9+hHGYOt78ciH
         XIszBMeRXoAQuRCM4HPx6CqNr/b+l5h99DeQPszB6X3Cw+pxMs9fRQjuLH5o8amGrQNt
         xgjR5HGp4XmCGVanBVceqZQmUGbWPA4YsG2BvtaUho4BhucybX9oPZWgXQaP+a/aLQAn
         KM+FLjj6rF0BugxyxeBYYfzb6069wWVlzooOqgxYyoY0AGpvW/K0QE7Ew8dMvreUPAZ7
         X6YAOFaOiEs3mJtfFB/TcqQy3mdM8z+ukDQsKlH4DuvtlrKcUM/oaMrmF+KhoD0DtoI7
         N42w==
X-Forwarded-Encrypted: i=1; AL+hErHajDiBytfG5NnQWeXg/f0DIznve8bPO334j/eIRGW3IWkUmbyyh8zBGT0gLbCXqanVmblHaenawnFdtA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFmN/fW6uHkvKrM9ejOIO22eiiE5GkPb+E8mJQLjwEaWNS3n5nE
	LMCdO0PbtVkY/BzjqcMHJQOz5ddFi3vvXZcdD3yXnI70oQujZzOAhmq8+HUQp2tw5uZg3VOYdAk
	rWix3jPrMwskj1vJPu8cwIkefOuwDl1QxqEFfUvFi7ZRrurQXY6Vs+ocx15jXWEW0yA==
X-Gm-Gg: AZFdTZcLld3mDINJGelRL2ZDSoydw4aV0foiuX/2IcfuZx09+O4af38z6kgQa2Qw/DV
	vWf6rHAr0YH1RTvoiJU8ryI4qZ++YymcavdvBu9eRS72Uc7quFwHwBXf3LphvzPG4hCOQlKx5Lz
	JHH4beiq/G5Z8e1i+ifdAyLxabBiVZcmerox9xdAXQ1Sjbcfd11VFsaPRnGiQUc7V9Wo32irRJu
	eU6h974fnF6mpnX9md6Fh7LBR7y+52XipGCvV0ijNZB/VhnsvqsGeZEU8z++vpvZ6ETzkp0cbtz
	31kCGb0HjY0uPOnMspjVWJzl1RtaQ/B2F1gDoyi92WwS9rs1iaUIMzu0w9dzqnyjrshvGJhC+dO
	ml6Zs4HnYxNMGNV8QZpKubZrN4zfktXe3dEEoIxeBUKj1pl0zeVcVU05Gq8qUi3EI/PQX9RE=
X-Received: by 2002:a05:6102:2123:b0:7db:1a5a:e397 with SMTP id ada2fe7eead31-7db48f930bcmr3913159137.3.1796916805295;
        Thu, 10 Dec 2026 07:33:25 -0800 (PST)
X-Received: by 2002:a05:6102:2123:b0:7db:1a5a:e397 with SMTP id ada2fe7eead31-7db48f930bcmr3913100137.3.1796916804773;
        Thu, 10 Dec 2026 07:33:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66673e70sm1979029a12.33.2026.12.10.07.33.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:33:24 -0800 (PST)
Message-ID: <ea8eff76-87f5-4a72-905f-0e6d9d0798c1@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:33:21 +0100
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
Subject: Re: [PATCH v3 3/7] soc: qcom: pd-mapper: Add CDSP domain to SC7180
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroksm@mail.ru>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-3-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-3-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX7Xa9PHlmc7W4
 eL5SpH5Q87nUo6pH3K64+U9b70PcPPzfFeYOL9bbgWjV5OwLEGSc2TtXVKXk/QT+7tZZ5qhGnCi
 AAgpE0iA6WGf2KAm/BVM85wVpWE0uvpqutX7qsAqUiFHYEsCLY/E/GPEprSuIgvHEW3QedHofuB
 6W2eJVqugeZ3772uAElNN2SVLtQ9UbT1Hj5TQ0pfsd1Z5eU29BFphqMxtsREpMRCf7TDynXA5yU
 nUA5oOHhkXkvZFPeMuy0Yz9MuiZnZmVpT5ynHFfAtnJc8crDWVjerNF+riKZ+mpAET41HUo8a5L
 fQUHR94kDLJh3biMcdszQbne+RSfFX4FCbxlcSxu5Jn13olVbxo2pALGx+nDm+liN7odW2oCslK
 4vG23gpdM7a5J0y+fwy1loBCXM5LO66GWnVvIvYN99dbS/KhjDKcwM8zZh0QRsrEJv7Q7xZaLCU
 J/2CpjQKp9ZUjvFTpCg==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1ac645 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=RgBw9RmQAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=YHDNTSqJ_JKDQfqsXdUA:9
 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: rza-ibiNnKJ19qDIY0OzChHdrCu2CoyW
X-Proofpoint-GUID: rza-ibiNnKJ19qDIY0OzChHdrCu2CoyW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX4eu4AB5rM/FF
 wHYf5ZmKks5cqcFOuJAWQ1IsHKJvMuV+52CZbkp06t5w3SsJUggABnPVOO6YTAiZUpNqM8dcT3U
 CiTo3vroJvoDhIl6qmSBchIsPO9Wmg8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> Add CDSP protection domain for SC7180.
> 
> Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
