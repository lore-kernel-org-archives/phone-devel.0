Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303933;
	b=ngUze4FjnDIS4MPqE0HWTjxnfegAGgBsXYJ9VLTDGkmgjd5ec4YeqKHdQxwc8MAh03jw
	 kn+lsmUPJavLnCjwPHfUFoBYHhccTZxFtCNAqNbxSiuiAj5NYkviJQQjUIgbREnJDenAr
	 hyEfjCQZ9l4V6adzEk0Oztdz43+DsXXbFJOsXz33dXSWcUTUbousCmbNlzrcgVZgPc8C7
	 9JmVCje7V7aoTX/re4Nentn9Hl/VZ2gbwlFPuhLxDk81mDwvxTd2EriEzvxqcubEPuCXF
	 HTv4RNo+GMTKKtu4v6RrMUb4afgSiiDFVL2qtk8MDUPQLuUFUvDa/l0KaAWEsUNVklg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303933;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=yL9o1JgELhwsV5fFpFJA6rluA7rPQPJycHnhfXyEfsQ=;
	b=NNz39SoXPU2T6xP89hRiUYDt22DxAs9uhaMvo51amntPWrtHNgl0eEy12NFz6UAI4vu3
	 kBWf/yqXDItJ65HIntBbxWvyHZAqQ94/sADEfgysi9Xjbi1U+MQXuhwex5Xl+5OtEmiRW
	 XFaOkfTfNu0LTHv/xIz48G2WMySuNt4/pqw8GSeU+ZCWp7h2/XoJQe7AfQrv2Qx8Va7cN
	 V0TFL41S5BUX12hOBu1f91mvEK4xL5m5VYE9R9KI2YUL0/80pecG4aU5AURQwfTbcNxer
	 sJyGTiuDwnAAG14dQqrnItjLwUjPQFZyZtBcV1f54GxWPlf6SIxxJBqfgiCus6z3Qdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=JlTsgeiv;
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4914606A31D;
	Tue, 15 Dec 2026 03:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4914606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=JlTsgeiv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:
	Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=yL9o1JgELhwsV5fFpFJA6rluA7rPQPJycHnhfXyEfsQ=; b=JlTsgeivdFkt/C4udDPb9ngTx7
	Lb4hfK7kmBxh9+Rkrw6ZLgHAQnYPj9/K/Ne0Zhli0zV7HdTNmDKBf1zmJsPsdmqRIdHzwy4aXIUs6
	9lpZJiMJcsvi3jzeTIle/WlGE5BOhIjSwquqW0w9ksJuNcKSVh9A90beDaTCZ6Xvg+oU=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xdIqw-0000000GOA0-2fig;
	Tue, 15 Dec 2026 06:05:23 +0300
Message-ID: <6da489e6-76fd-4910-8f88-94f5e313a029@minlexx.ru>
Date: Tue, 15 Dec 2026 06:05:21 +0300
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
Subject: Re: [PATCH 2/2] drm/panel: novatek-nt36672a: Add Tianma panel for
 Lenovo S5 Pro
To: David Heidelberg <david@ixit.cz>, Andrey Derkach <gabin278@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Sumit Semwal <sumits@kernel.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261214143351.94173-1-gabin278@gmail.com>
 <20261214143351.94173-3-gabin278@gmail.com>
 <1c716f5d-68c2-456a-b791-7437f498362f@ixit.cz>
Content-Language: en-US
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
In-Reply-To: <1c716f5d-68c2-456a-b791-7437f498362f@ixit.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/15/26 03:48, David Heidelberg wrote:
> On 14/12/2026 15:33, Andrey Derkach wrote:
>> Add support for the Tianma TL062FVMC32-01, a 1080x2246 video mode panel
>> based on Novatek NT36672A, used in the Lenovo S5 Pro smartphone
>> (lenovo-sprout).
>>
>> The init and power-off sequences and the timings come from the vendor
>> device tree (qcom,mdss_dsi_nt36672a_tianma_fhd_video). It looks like the
>> Poco F1 Tianma panel but uses different values, so it gets its own
>> sequence.
>>
>> Signed-off-by: Andrey Derkach <gabin278@gmail.com>
>> ---
>>   .../gpu/drm/panel/panel-novatek-nt36672a.c    | 152 ++++++++++++++++++
>>   1 file changed, 152 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c b/drivers/ 
>> gpu/drm/panel/panel-novatek-nt36672a.c
>> index a5c1b1b8113b..7550810be019 100644
>> --- a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
>> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
>> @@ -710,6 +710,124 @@ static void txd_x00td_deinit_cmds(struct 
>> mipi_dsi_multi_context *dsi_ctx)
>>       mipi_dsi_msleep(dsi_ctx, 120);
>>   }
>> +static void tianma_sprout_init_cmds(struct mipi_dsi_multi_context 
>> *dsi_ctx)
>> +{
>> +    u8 reg;
>> +
>> +    mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x22); 
> (dsi_ctx, Manufacture Command Set, CMD2_P2) // Image Enhancement
> 
> Please introduce functions and defines, look at other drivers how they 
> do and use datasheet which explains these.
> 
> David
> 
> [...]
> 
>> +    for (reg = 0xe5; reg <= 0xf6; reg++)
>> +        mipi_dsi_dcs_write_var_seq_multi(dsi_ctx, reg, 0x40);
>> +    mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x10);
> 
> (dsi_ctx, Manufacture Command Set, User Command Set (CMD1)) // Basic 
> Display Control Setting
> 
>> +    mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
>> +    mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_WRITE_POWER_SAVE, 
>> 0x81);
> [...]

Hi David,
explaining all these "magical" sequences is on my TODO list for the
future, but that's next year's problem. Need to wait until the dust
settles a bit, otherwise it will be in state of eternal conflict with
the changes like this...

--
Regards,
Alexey Minnekhanov
