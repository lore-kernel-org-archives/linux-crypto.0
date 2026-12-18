Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599227;
	b=uWUvAQ+TpxvpQEuBIeI7iJAWTU06OTbXrlQAbVgF8e57aBw1pbV1KTPciGWPVH4gbTWx
	 1RN+k6QWbu5zCwwqmFAGA8fg6J4FtZ+Ppxzy1+V117pznS4N8mj7MdcXyhJgbWB4WzYxz
	 Ts9L4cCJH44jjuqP3AJavwsUwi3rqYU+Qep0EGVTd+KvgyliD+UDMEAoP66EqVn0EqwIu
	 bfuwHc17ynZ1BF/EG0NiCUeMAILjta2Svs9C25pfNRBmAFkq79rfR5vCe9uihP8kBmRhq
	 lMPf17ptdW7ZrQw2YX2zpVy3AgJA92kbOyRZ+QNeh8yP00st5hFMFd0SGStGfAZVi9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599227;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=N1gycd3AqrZbt827wOWr/DuJjILhIX9OzvQ5mYpfgm8=;
	b=VyJlr30rGVqPpTB3D/qWLd1PW7QNfSjCII1WFU5L3AEQA+x/SQeJm3Cx+T60AdFf7RXS
	 5Xkqhq6bT7cCrIBiWTWzYEigOtKjNlxAlpUe5G0xWfE8AQmso22+nHznzanJ6JxsF+2MC
	 G8lrqGakIhu4+ld9ItAtAAKn4cqPzKDed9z8nrerxnMwCgVM4O8xMseyVqlTxpWyiE8pt
	 BznJLVuCnP0D7BSKxW2E4Y6U0lum1zGSes4vyV4mW3E28CBjDRLllpLOouM1OrfwLgl6c
	 q96SK0acMaCen6Ry5npmAE5Ck5lmYqu57Ol20quuVK22ro3wCGqNd0bzTpSQsC/YoyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvwSSPuw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CF4DA606A692;
	Fri, 18 Dec 2026 13:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvwSSPuw
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7DE2B1F000DD;
	Fri, 18 Dec 2026 13:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599227;
	bh=N1gycd3AqrZbt827wOWr/DuJjILhIX9OzvQ5mYpfgm8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IvwSSPuw3bgLP06I+fuxvXhTzlXlI1WGISkSeRBFKmNmh+QtPdQLEOWHOqDQEh56K
	 /BbgwCqzmxskiVl4KKMWD8uDIoEfG8x+xeWw9C4KMRrG5uU6GC+YREknyqg5iwC3ka
	 1UebvfV0kx/8smOmLOpkCsQEHwSW88DxeBWEzNKfO4Uz5FK/fS9qjI9nN1WHEaQnrj
	 de+7+MqpFS2NlB8nQqO078Sj1bD68zHlQoumVPjk/9qOpxeCm6nW+yo5SAY+JSVaqI
	 XmXEhxeeqRCqiVdwR26zyn/n/7fh3YAtPtEgAWT7A340GplGKd1fvn7qZPuQ/j90/M
	 MGF4RM20QJXpA==
Date: Fri, 18 Dec 2026 14:07:03 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Frank Li <Frank.Li@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-mmc@vger.kernel.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 09/23] dt-bindings: thermal: qcom-tsens: document the
 Camano Temperature Sensor
Message-ID: <dheg76nhoq732drucbdgirf7zppkywyiwsjy3mgkujmiyx6akd@j5vn2rvpxemq>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-9-33971f121835@inferno0230.in>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-9-33971f121835@inferno0230.in>

On Fri, Dec 18, 2026 at 12:25:06PM +0000, Aditya Choudhury wrote:
> Document the Temperature Sensor (TSENS) on the Camano SoC.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> 
