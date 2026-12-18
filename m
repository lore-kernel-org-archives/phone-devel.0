Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582653;
	b=0L+n9gevr6CNTxstnH+aCCI8YItOyaJ4NZBR07PKNU3DWKzICi07E8W61qzEXKWztURI
	 NjWQ4qHKJDh1D04sJI52/t1+2rJFYz7h0Pp7ikqy4zWrUIqBz2eLpl9B1Rlr61KSYtNcU
	 Z8cmdjmd6poURowqQuDf15HIXqBkxwWkTGamI9DPtuH7VtcMNdMx/IrlomdOduTKHQT0y
	 tQtMbZsPibAhIgwVzNEiWV4bBOuyWb4tCHnnBE1gczBvZjzuxnWtnweOKzn4PBWtGZzA+
	 8tfTDhdlV7CCXeZcB13yVpy0aDAjzYl57fe1a2+YsYKtR+P45uhmWlRptu9E+877MtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582653;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GAlyV/Teh3TLyCI49l3Jy0KGwNwcs294ExmfYga9Igo=;
	b=lOov78HsJP8KbIJnKi6s2bNoKKfkiGWyKRoCkm9vkjok6HJC3voXKpQOi+adLfb3bsDf
	 Svoc0LUDJAhcfRryDxkUr9IioQRep3jY1fRA8NM4nc/e68e9lwat21akq74qnfX6Ea98G
	 LKQyvSSXVuKhpXYk0jlE5tUB5COs7exsbf+u3U1SE7s0Uy94xK+/1HIfRYzhmYVDoZU2m
	 iAjNp82Y2C/rrywVV23ZkM9Pjz91aLLFJl8XBAZWYJNKj7c+70F/t5UykM+kP4MxFFbFq
	 QNqfkPBC/u1Y2+HUaySyEUCU78+otOQmUmKFMLVufHv/FBsK6M1w62u7RnoYIMNCCDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+TROMdX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F31606A33E;
	Fri, 18 Dec 2026 08:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+TROMdX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44CC51F000DA;
	Fri, 18 Dec 2026 08:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582653;
	bh=GAlyV/Teh3TLyCI49l3Jy0KGwNwcs294ExmfYga9Igo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C+TROMdXR9EfC2mWucfe4DraoBfQ8AjSjVYlpqYsPGAx3V8KgdEaXLn0I3bgoKiB3
	 iYizzZGuZDKVO/IWopYJ67ZHmVd1CQD8DfaR4XVZh8Bur0V1Mm0SO5c7tUtRbHuOsQ
	 XLAy89PkOWQSXudY2sAAOk91J1VQMgQHU9OibdHo2owbM8hkCn6D3Y1yTsW95ZKICO
	 ggLkVS54LWOIKD6OZuLbJOZkacVz9thOJ8se4jDux/w7hU7n05BoVAyuhyuSYlYjqc
	 fvKCcYVRLOlmPenQ1rHwZSKZG0Vicrt0xlScLsJ/ZTk9feXcyTlXMozsJXjzzuY7B0
	 bY8f8DKHAtLIA==
Date: Fri, 18 Dec 2026 09:30:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>, linux-usb@vger.kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Vinod Koul <vkoul@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-phy@lists.infradead.org, Matthias Brugger <matthias.bgg@gmail.com>, 
	phone-devel@vger.kernel.org, Neill Kapron <nkapron@google.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-mediatek@lists.infradead.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v2 1/5] dt-bindings: usb: mediatek: Add MT6983 xHCI and
 MTU3
Message-ID: <20261218-elated-watchful-seahorse-412cdd@quoll>
References: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
 <20261213-aries-usb-v2-1-0ed499698d2f@yahoo.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-aries-usb-v2-1-0ed499698d2f@yahoo.com>


On Sun, 13 Dec 2026 22:20:47 +0530, Venkat Yadlapati wrote:
> Add the compatibles of the MT6983 (Dimensity 9000) USB controller, which
> uses the generic MediaTek xHCI and MTU3 fallbacks.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml | 1 +
>  Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml     | 1 +
>  2 files changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




