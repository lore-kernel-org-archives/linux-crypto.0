Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415584;
	b=1nGCZQvyoqKSQCRZBKQKH94+Q3S04DNYqToorfsIBleMDeqeH0afyYgwVY5hjJISI+SP
	 8D/iXNidJqxsO0y26iRBC+Ao8OG2kYgt2B8f0/O8KCOz+wUpxtFUWWp8pEdVDBdbbUQ2e
	 uH7DGr8tHU/LOpqPZEUGisFOw48DWvGQCWlYhyzWCzua9auqK/WBwaQfA9KKhT+fHB5Dc
	 hMG0PkC2sIiaMYNWOncX9UpBQYJvhVqbnxYDq+w0PB8TpRrfUucCoTb15DzCT3mhaUiV7
	 f+yqAysBjJ2AOCQTYmYPIHPSUzjEdycbLyVtqLvTsKJZqmhD3vg4wPsRzqat6bZFx4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415584;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=DBETMPIy7TUimd5VzH9MUukjduLMofDqS0bZTiaZAp8=;
	b=nff4cgSjg6MwiGI6aM8QK3MJUzLyNrzJULAWyz69lfOS/9+6tHqX356/q36RrwIO+IQx
	 bU0N4DBcZzHBsi2V4kh6APPy5CWX4ug4J9LOXrd8gRwie8pZrhsdmhYdoxInd4Skozf45
	 PZXHMMrx4u9hYAVgQP6R8igu8U7VSzStOxBeY9brcQz74dYxrrFNDFQ718Hb3XQa9Lch0
	 UEeB1BLcF5t7gVKox3FC3Y9S5k+bdvtgWmY3zHJISwYYAiW9R442YujWou4djboS6W1Qd
	 XhI18KFcoDH5H5JJJs53Z9GlBeMKwtR5kBiOq2K/Z23DcSvN+j4WasH7YFfU1AHkcfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbznmNcz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF67606A31F;
	Wed, 16 Dec 2026 10:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbznmNcz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 446131F01566;
	Wed, 16 Dec 2026 10:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415584;
	bh=DBETMPIy7TUimd5VzH9MUukjduLMofDqS0bZTiaZAp8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=BbznmNczLseBgybZ2+XrkaxOhcA985/qtWcXdSMjptrFYIJ4U1BL6/0kCca6qjmb7
	 pcO3pp3MXEz1ll1YEJaJgzAzwowcUw23k7IzcI+WeOKE8GnBVLUEv+42ds4zYFSJr9
	 cMk6lvt8U1+FGEOWEU6bjfsSWxiugHd+a8P+r20qod3t73p2AflV07kxl9EDOylDnu
	 jMlSDSRz7IstcHi4jJs4VySTCoJaqFcVMDUThWWIivQ5eYRN7YNHw7SegzXBWsc5fQ
	 +wUAHq+koJFiHvOwmoQ6IxrnScS1m3Ek9Lpy9gE9UN+AXgxb60djo6lgH8xhN4kg0a
	 bm3XA27wpX/vA==
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 20/22] dt-bindings: arm: qcom: Add Camano and the
 OnePlus Nord CE 4
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, 
 dmaengine@vger.kernel.org, linux-mmc@vger.kernel.org
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-20-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-20-05cf157bf454@inferno0230.in>
Date: Wed, 16 Dec 2026 11:06:20 +0100
Message-Id: <179741558089.18224.8584241042442924455.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 11:06 +0000, Aditya Choudhury wrote:
> Document the Camano-based OnePlus Nord CE 4 smartphone, and add camano

Here "Nord CE 4" but compatible "benz". Please explain the naming
reasons here.

With this addressed:

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
