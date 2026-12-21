Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850998;
	b=O2DUBsGGXMTVYuN4f+ks+z4W0yRWX4dW7DL4B2ftWY63GNOmesLxPkBvoTDuzDZtVSw8
	 AvQ/punPGuIYovAkFy6ERwx7oPvjkXVIU0GKBNiWQydUs5uboZkvgieH7gdUjLYz/8ODQ
	 lqtkr0Foc8D/xpHujwNQg5M7M3DrzwQtshPBVt9sbx21Srolr+/GWM7lwARKCbjUOlS2V
	 5ooiq8cD45HEDs9wD8HZKH2KvqwCurF1+89YwN9vWLRjeFLaMPcYRAtMZ28BCju72b/G/
	 KcCd5xtN92e7LLafbau8oRPhww1p3ABOilK81zXG/qOzQqn/LSPjItUGumXxXuWTrzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850998;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EwqwwKJIvKbhlGcJpntFMXHhIA4F9L++OSyFUFyrW8g=;
	b=jdIcm0mL//Yhn9pyYtRsOKv6QPCuFLsSBofOXmP3h75VwYgKAxZ0ukJOJl/VB5lozB4e
	 0ABLoASo76J8leNBHuTYzD407TmWbI5AJmoIlC9bFOdqk36+cESYeie0G36rtAx0lC4An
	 1iSDizGg9jMs+WWfmewDsSLBh3LUZoyy/byQCvlYxSWeuQ8Dvf1kyFbj5jVujpu/reyo6
	 RoBxe6oT4TqhWKeNMuWKhOhRfEKWBl0c1PbQoAicQ3D2OAZ3LY/U9OdtVvgn7qTVXT5ul
	 QR6wSM4HriflhjdBDVIQVf/HB1GO7tt1RTfM5ckTEsvPt3ib3O+AQrfMbHFunO0hZQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkBKfpzf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C2C606A31A;
	Mon, 21 Dec 2026 11:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkBKfpzf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBDA01F000D9;
	Mon, 21 Dec 2026 11:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850998;
	bh=EwqwwKJIvKbhlGcJpntFMXHhIA4F9L++OSyFUFyrW8g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lkBKfpzfQEEr8gIiG+gLNg6QJppeJvXbruyyPYw6HBnkBRwUtwin/9g7ck4Zl9pvS
	 i5rXg/Gs+KxqBDkk6TVIK+59A0jmmBEYsihAnIqVdGWTjZyIZkH//JerujQs7+FTN7
	 MRDD0IiDQV8G9MYqHlHjODQLTMbhFyYFFO/iw0KJO2fRUoiR4/dk4QMzblGZadz/LA
	 91+MUuEl96trAEV+oOtjSkZNbG6yT6SZ1RJoqXLMLeHCpSUjNR86uIiBef6GMy2At5
	 iw1Z6L9vGnofnlp0MsWR6zN+ZEiLBQCjtifjrlY3+uBm+RlF8UAms7N5CuMsxxIMSL
	 /YTRvhHa0Ki+Q==
Date: Mon, 21 Dec 2026 12:03:16 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	devicetree@vger.kernel.org, linux-crypto@vger.kernel.org, 
	Herbert Xu <herbert@gondor.apana.org.au>
Subject: Re: [PATCH] dt-bindings: crypto: qcom,inline-crypto-engine: document
 the Seca ICE
Message-ID: <20261221-accelerated-speedy-silkworm-2a46db@quoll>
References: <20261211-seca-ice-v1-1-e33514f059cc@oss.qualcomm.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211-seca-ice-v1-1-e33514f059cc@oss.qualcomm.com>


On Fri, 11 Dec 2026 15:33:28 +0100, Bartosz Golaszewski wrote:
> Document the inline crypto engine used by the UFS controller on the
> Qualcomm Seca platform.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




