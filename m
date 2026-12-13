Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203115;
	b=r8Wwuqydtf38o/JPE1hamVSbJdXO0lDuyt8XKNJB+vJvXDRd4e9AHhfCU2rsKPhQhv9x
	 iqH4U6/SlCzM2K/dOrUSijTdKcXS4TyH0PBAa/rfOLlsda/e34dSOmFv48QNsQb4BxHIK
	 P9UvPLenza+lxBp9Dt9usHbAiMngDSaEHdn217zjr/iOp5Xsk6xXHCfIeioih+OkxFcCF
	 vrBR74R15fkfBoERVpBgweW0ldlzaxksDleWLWnjzD/xavDzKaMmeqEBuVF5EodEGiQMu
	 mBH8FeRDchJ1RFJw2ubtbu17c0cmLRm2SU9QEJW2tW6faB0McRSwffezLYG1VybL3Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203115;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=NCcwNuRRy1koz5QGFd1AHBE0bVkZhafnOUsegAiy1rQ=;
	b=F4qtkI4XJs8WTbm5d5SrI55DNHmoeeOIdhK6x+3quY2dkiKN6KGIYBA9VEi5I6VRNK9+
	 iXi3HhG7repI+nZvXOjfl/F47lQSFjAkNLl44l8nil/hFvzew+V/KroTHgvS8Z7osmlSs
	 tUowiL6p6DAe8C58y33N/K8qS+z56T4NjWujR8TqCHxApXd0gfpXEH0aEyUp5Eyh5gnIh
	 VqCARodP5z6FR2lODqqbepgPsBnsRr3lqp2ihyIk6Unr2z2VFsF4PNcQF2RvgzDxFjpcp
	 L5OFQZY7ugi5TsLaPaW2KkVvavGn07+5e1lYGSaNWD+5bScTw9jeA3RsFHkf8n/DfrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=lCr9v4ql;
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58AC606A330;
	Sun, 13 Dec 2026 23:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A58AC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=lCr9v4ql
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:
	Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=NCcwNuRRy1koz5QGFd1AHBE0bVkZhafnOUsegAiy1rQ=; b=lCr9v4qlxpLmX6u+V+fFV6cQ3a
	sCbFeh7DVcS7XoMssei1acd/op59fAa4LMP3B4lIF1cKkGts5doc48PTnlxSdt5NHsk93pGn8XsN4
	szMTURosVkVPThfjntlRsnLcgfdEEUyQuKQeqUCQ6uKm47ovlRyC9YdbJw/fi8/rrpzc=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xcscV-00000003Tfp-1AU9;
	Mon, 14 Dec 2026 02:04:44 +0300
Message-ID: <99a33718-1dab-400e-a920-17c0ddd59f26@minlexx.ru>
Date: Mon, 14 Dec 2026 02:04:42 +0300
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
Subject: Re: [PATCH v6 1/2] dt-bindings: display: panel: novatek,nt36672a: Add
 NT36525 CSOT panel
To: =?UTF-8?Q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Michael McAllister <me@michaelmcallister.org>, phone-devel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261214-nt36525-v6-0-3f77e955d590@gmail.com>
 <20261214-nt36525-v6-1-3f77e955d590@gmail.com>
Content-Language: en-US
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
In-Reply-To: <20261214-nt36525-v6-1-3f77e955d590@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/14/26 00:20, Adil Hüsrev Tepe wrote:
> The Samsung Galaxy XCover5 (SM-G525F) has a 720x1480 video mode DSI panel
> made by CSOT that is built around the Novatek NT36525. It is a single
> link panel with the same three supplies as the NT36672A panel described
> here, so add it to this binding. Its reset line is active low.
> 
> The panel has no OF graph connection: it is only a child node of the DSI
> host, whose binding does not require an output port. So "port" is not
> required for this panel. The requirement is kept for the existing
> NT36672A panel so that its schema does not change.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
> ---
> Changes in v5:
> - drop the new file novatek,nt36525.yaml and add the panel to
>    novatek,nt36672a.yaml
> - rename the compatible from novatek,nt36525-xcover5 to
>    samsung,xcover5-csot-nt36525
> - supplies follow this file: vddio, vddpos, vddneg (were vdd, vpos, vneg)
> - port is not required for this panel
> ---
>   .../bindings/display/panel/novatek,nt36672a.yaml   | 70 ++++++++++++++++------
>   1 file changed, 52 insertions(+), 18 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
> index 5d16d851172..b7e077e0f48 100644
> --- a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
> +++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
> @@ -4,30 +4,34 @@
>   $id: http://devicetree.org/schemas/display/panel/novatek,nt36672a.yaml#
>   $schema: http://devicetree.org/meta-schemas/core.yaml#
>   
> -title: Novatek NT36672A based DSI display Panels
> +title: Novatek NT36672A and NT36525 based DSI display Panels
>   

...

> @@ -54,7 +59,17 @@ required:
>     - vddpos-supply
>     - vddneg-supply
>     - reset-gpios
> -  - port
> +
> +allOf:
> +  - $ref: panel-common.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: novatek,nt36672a
> +    then:
> +      required:
> +        - port
>   
>   unevaluatedProperties: false
>   ...
> 

Hi!
Isn't it a bit strange to drop "port" from common "required:" section,
and leave it required only for nt36672a fammily?

--
Regards,
Alexey Minnekhanov
