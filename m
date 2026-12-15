Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301691;
	b=q3dgCQjmoILkhugzzjLoNwPWk9CukB3T0dj+9N2W77NkeRRP8bXpT7dq2DMU5fMLRVNz
	 spqxxq8fTdDm41B4o3vEsJvy3ipNlQ4GKZ8KavuNDsluTLwqNPGbsTcmZXKSWZ1GDBZDk
	 jslwSG4w8Ym80IkBR/rG0897zGEmooiHiy5xVF8SUuADgJsPgND7vuuGLAhhg9ezLuvOk
	 lJ0c9/eD4qvqtDE5BkxSJYq4l/NDl3dnNhxrSTraP6yRIhdx/xNIIZZZ3Swn4M6wcZZWJ
	 hfuHlDGTf71c3mtmbtZ1QNGgUQc+t4Ftr14tw1mMRnwcBXUllZhrcDe+vOKZzU8x3FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301691;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=TDdWuLVpFkRXMK9NcvybRcUkXgyK4b/2Jp5ZZ501b4E=;
	b=OjVmEV/c1IrCsskTY56eGFifrN0QgJIr9TOsYw+8VF7QjyyAzq2VbZnqBHC8HuCf4CyD
	 6/dyfd+8PVX+luU4z/7V1uLBRhaj7YcY4kqmb6JUeonRoQuxMxh7N6vMMgDwmsQXIWLd8
	 F8A/SrVL/3Pa0QEcA1kgAipeMWYfPIn+oFmJ3wM/bk7Dvk5yRmW6A6NOnGukC+SKN8PmS
	 54PdJKV2579nRYn1aNn0R3WHx8cY2Y1beddhnzKg47yGXTqY/GTGCx1L77Y8Y1xl3neZM
	 9U4+nl8k63viG8czH6Xse+VQF/zRkS/RKQkySWyqsks2GKPIY2XQGsKXQpmEgThnsUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=jwnPDvDE;
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FF5606A68E;
	Tue, 15 Dec 2026 02:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FF5606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=jwnPDvDE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:
	Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=TDdWuLVpFkRXMK9NcvybRcUkXgyK4b/2Jp5ZZ501b4E=; b=jwnPDvDE7Gvq97uFwpQ70xqKfT
	jdydiUqkMbhxwyIBPldtCKWCxEwfD02W6G80ggYllwgDzMrgh1dzbdRiFGPcrn8PwR5uNF27Z5Ti8
	9fzgSoI2pbksVk/QZn4sDPEZhCTQoWxM2OORNn17FPwjAgxdciLzXmkh8M2m3Em0gT/8=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xdIGi-0000000GC9g-0hWp;
	Tue, 15 Dec 2026 05:27:56 +0300
Message-ID: <46e0e811-1ed2-49e0-b3a0-4c7408f820c0@minlexx.ru>
Date: Tue, 15 Dec 2026 05:27:55 +0300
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
To: Andrey Derkach <gabin278@gmail.com>,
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
Content-Language: en-US
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
In-Reply-To: <20261214143351.94173-3-gabin278@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 17:33, Andrey Derkach wrote:
> Add support for the Tianma TL062FVMC32-01, a 1080x2246 video mode panel
> based on Novatek NT36672A, used in the Lenovo S5 Pro smartphone
> (lenovo-sprout).
> 
> The init and power-off sequences and the timings come from the vendor
> device tree (qcom,mdss_dsi_nt36672a_tianma_fhd_video). It looks like the
> Poco F1 Tianma panel but uses different values, so it gets its own
> sequence.
> 
> Signed-off-by: Andrey Derkach <gabin278@gmail.com>
> ---
>   .../gpu/drm/panel/panel-novatek-nt36672a.c    | 152 ++++++++++++++++++
>   1 file changed, 152 insertions(+)
> 

Reviewed-by: Alexey Minnekhanov <alexeymin@minlexx.ru>

--
Regards,
Alexey Minnekhanov
