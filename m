Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341279;
	b=uhjzpGNOpZI3VXxfzVTjiY6SQtX5REsH2ldU+lMCk6jU4o4jBlImLjY89kcXQK2bUzZn
	 RvDPY1oY1JMiOBl54Zj0tMLqhmRuXbkOj2S34POcmw5Eo3nWMJhHZr87V/emZ40zzG0ua
	 Rvf6otKn8MpDWZiMefwCdyYf1mY2dA4aaGkgTlE928+LelAU329jg5WXjfE/KC/I/o9Cs
	 Nw9zsPTC8ImzlBl5DnQNPQLOoyn/f1KtiZJTKK3H5dq04WIQO42BchbdtRNyoK6Ixg87l
	 83rE9a6R7vkyZFXQfii1JduBkta8bTws2+EWYa0ep3OUhpslrO6hbsauB2cadMyGzXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kH0WTpiF2h7YXcH+L6OnavMULzgnqoXFAuYAIzhpvjk=;
	b=rCp7xAQsXTxd4Ry3zfsqJoK4zrwr6F1PZBbKsn5rFYqxNEj/Gww5Dcco52JK1zf0w2vb
	 4kDJ8oBWaYmW1DZhyey8Mvxg6rcNwIg89gRRZI2w7pFWIDRIcf6WAz29jFDza+MoGdOZL
	 +vE+JBcywmApB2hwlf/ossq5hJu+c/GiArEA3gCip+ZJlN1DTvDBNnTmhjT+KaImyqKDk
	 88FCLCpso4Shf+b/NVYPh0UvGkXmyZHF4AWddFzbq6aTB3+YCidRnA1xRAKEHRvysaLp2
	 bliYzYZWPsU5el7ok1uCdEwYV/yTO9oHKTUXfpYgb+xPyQ6ghzbJr65gghne2iLpeTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/Un+qd4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 62403606A6B5;
	Tue, 15 Dec 2026 13:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/Un+qd4
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C90141F00936;
	Tue, 15 Dec 2026 13:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341279;
	bh=kH0WTpiF2h7YXcH+L6OnavMULzgnqoXFAuYAIzhpvjk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i/Un+qd4ijuH9ajLdWWuxunmBnUuJka/nzjmzEd3y/9Dh/y/E/06mP3929W/oJ58e
	 fvUFtQFJshrGLuaOMGcArnZdiOXre1Txdcg6DNgtRgvLqD0PU2BGO7/0fgxqpPBIZ8
	 CeYEWb78+aJ4ZHK5H3W0f8KtAN2lH0l257JVSRxWhd04FbETbQn8/4TdMy713deEV/
	 77dmslMz8YNeoJrjmP0YWe3Qh/ExITtMiGfyr9m11Yk0xuaUkqSBYGGMwMIDheCzZY
	 XmJK05lPPJoMfxpiD49EshGig1G4rhhn/tD+wkJTX9rtBveLbOgq4t3mC0tXflk4Di
	 PrEKxKq/ttIog==
Date: Tue, 15 Dec 2026 14:27:55 +0100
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
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 07/22] dt-bindings: nvmem: qfprom: Add Camano
 compatible
Message-ID: <xts3flfbcvxo5dlfaywb2rmvlg4nzi42xpkjpk5xm5mst7zg74@merprs574orf>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-7-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-7-05cf157bf454@inferno0230.in>

On Mon, Dec 14, 2026 at 11:06:25AM +0000, Aditya Choudhury wrote:
> Document compatible string for the QFPROM on Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
