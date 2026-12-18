Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582637;
	b=tyKi0YeMl7D2vMA9K7njHmZBO/b2+UvUGLTlA9PqvHw/Dq7rX1wEDk8UYFpcvlduTr0A
	 935+ElymQnQ0a6fHPIdTP81zDQlmac7sROUpog7UbLMPWsxeVZEtAGybqn9pHFACAMTU3
	 mcIHeru9hshItO0stgKiZ88B+trOAqc2sPy6+XwvlR7gkeu+9jhDz1qcHfYqzGRXliTz6
	 J5O6v/Q86OLHD5jv8nPFOTolvxZ8WHh4UvnpZddjfY6UQl94i0+6lWn7vuoCR4E962D4m
	 CeATOMz3dqR6Ln5zQfJ2gW+vfiLTN3LIiO6vRpGibHw344OHztq9ia0pQQo8ke3nWDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582637;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/7Q8ppot9XJSVERtNvY1gjco7rnLa3WTakY1ui5Z+tg=;
	b=kEjGX258y5Z9O6RgJL1lDK0Fpd66gRiz7njsfSTXMPH8QZjOe1keyaGNuXr4WlzrJzty
	 YqBlOSKVMVNL0pjK+vDtZMDw2vzTlTc1jxLp5K5A5kTQQQ5TGc4vEeh680KhCjHenHUlL
	 y7bvdKSInCrIuGYnxgwYBtY2RUgGfgBBwWZIxYUCcCNSEdGtpMvRomLcwJBFQpBQIZd5L
	 tA+XnpgHKMUMNv6C58zgW/By58RxEI/EaYQH0cD0ZXMb+28Zqe+JBqgIvN3gFSLA8cyR5
	 bHs1wYBEjAIs7gQy+bluhRSBn3zrMSizpBdyM7iK7z7d/Ey5hikjGKawMqAuQrYPKag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7c6IuTq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9039F606A332;
	Fri, 18 Dec 2026 08:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7c6IuTq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 629FE1F000DB;
	Fri, 18 Dec 2026 08:30:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582637;
	bh=/7Q8ppot9XJSVERtNvY1gjco7rnLa3WTakY1ui5Z+tg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D7c6IuTqWuy/THcC0pnQemH1m+4J/qqruy7ueHdc3MxVX1So2CtJx2l52nKZmjASJ
	 Obuq3K8ffJ0RKm8O0S/G/vmrNpMH2FE29a9+g1YCI0zKlv0rQOE/noevO8x+WZ/FRP
	 wzkOy/7CIMt1NjNthEybHklE3KPCBcSTSbuZ75aovZxLG3mYkrvWYEweg8ceVHN2rb
	 +J4CpbGuxzd9bWctsYfbw+0wvL4Wy+HDyq+nL6u8LN/MLedHHgwvScPSPSiT2s9FMw
	 LwG/9yO1pVmZC3x8KQGAj4PlA885vAJtkp4b4nJxogboD7MPmlVsGKETu0g+dl9cVO
	 AK1sR/P2IeVgA==
Date: Fri, 18 Dec 2026 09:30:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-phy@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 3/5] dt-bindings: phy: mediatek,xsphy: Add
 mediatek,force-vbus
Message-ID: <20261218-dynamic-salamander-of-current-3eddec@quoll>
References: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
 <20261213-aries-usb-v2-3-0ed499698d2f@yahoo.com>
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
In-Reply-To: <20261213-aries-usb-v2-3-0ed499698d2f@yahoo.com>

On Sun, Dec 13, 2026 at 10:20:49PM +0530, Venkat Yadlapati wrote:
> The VBUS and ID inputs of a USB2 port aren't always wired: on the
> OnePlus Pad (MT6983), VBUS is only sensed by the MT6375 PMIC, whose

This belongs to the previous patch. Add complete device support in one
commit.

> Type-C port controller reports the attachment through the USB role
> switch, and ID isn't connected at all. The session signals of the port
> then have to come from the mode the PHY is set to.
> 
> Add a property for such ports. Whether the inputs are wired depends on
> the board, as the SoC still has VBUSVALID and IDDIG pin functions.

Best regards,
Krzysztof

