Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795949281;
	b=kOZL+7x+4YbNqqf5R5BFnhYbQvBd/VvmODdN3TYDTO3HGl6KRzj7VT66g3Hf9eP/TMr5
	 v3lC/5CeCVPaWLizx6FKgWQ1O9yaxaq1fTbqWvTAOdX1JSVZykJnwnD8tMKOC4HPRSX+B
	 ZxLiYiijTPGi6IEdTLRxsyWJ4uS22iMqkqtCtnKnwX12ZqMsvEY3HkxoqgokfqBeRD+MR
	 0CanAEvz3tIhqp6/aEUEZ9kggh71FAcB+TBrw71bGq3eLVnyEsBVHvKxGqV5gC1G1WNxE
	 CMsN8cHcP8SrpcNmjEINr4RiGUk8esKBTv/xqqy8D4C9wg0mXh0zgNHiabBPL9s+4Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795949281;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZwyYxAcmu9btF+5iGVqm9gn1QtTpplmJfe18H7F+m7Q=;
	b=LuR+lWg+NfzxJbHWnBbI8sotUjZSaaFgJYdB8HGlICSeqWn9ipNSXWxlH7Kjrxmvnh3m
	 sf9sDWt0XKq1PMCmrUlpL0bJW+LPwRX2Mfg4tAIdVzPgQvG4sVNBi3iisiZ0ZVL5xxzQ5
	 v5JTnXv+3XUZmze++j32ug7UMk+d4xDqkkYpMAedCRrly67ON4k1YyIZ82TRauYmbx0cf
	 cD39jY1zTAimUdTwfkfmQyKEH40WQoijYs6QvLKpilS1idSoplcyVyBh0GqYDrmtYbPS7
	 t5AInAeBzFm1kVjIVFPd46DbEGjAnAQCN6fk5+ODM/fO0LK0WgFYXc8gaKWKlaJkvAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MboVnEeI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C1DC606A31C;
	Sun, 29 Nov 2026 10:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MboVnEeI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 998961F000C1;
	Sun, 29 Nov 2026 10:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795949280;
	bh=ZwyYxAcmu9btF+5iGVqm9gn1QtTpplmJfe18H7F+m7Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MboVnEeI/ILKYpqP1ztEc65BbcmatQCqhImm+Nkf8Qaj6FTrDxxsOONYE+pn+tb9h
	 TrKwJxf9HG+V9qnTM2OiCEZ2NXPvdpzS255fYJiwJiJv9Zl9pm1i2khEosB4BCdpYq
	 6uAqqzt6O8kGvhLThYy1kC3cZZHBqVxPpEie/ccz42dkdIAuOxW413ABTwYRcY3iDy
	 8dGCBEfj2qfpuUcZnlaQlw2hiOG6gwUFnHX1fGGyh9oJHxVilh5/yAHIXwLxZIGQz7
	 Z90eoXze023+GHOFDsulT/C/WpeaXUv9o6OQ4Ad41nyQm5LmNYVFEBVhQfJGR558Yi
	 Ew1Uxn6R1EnCg==
Date: Sun, 29 Nov 2026 11:47:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jose Nieto <jnieto.alaber@gmail.com>
Cc: Corentin Labbe <clabbe@baylibre.com>, 
	Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v14 26/30] dt-bindings: crypto: amlogic,gxl-crypto: keep
 standard property order
Message-ID: <20261129-transparent-tanuki-from-arcadia-9f1d93@quoll>
References: <20261126193241.1471372-1-jnieto.alaber@gmail.com>
 <20261127120103.1532882-1-jnieto.alaber@gmail.com>
 <20261127120103.1532882-27-jnieto.alaber@gmail.com>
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
In-Reply-To: <20261127120103.1532882-27-jnieto.alaber@gmail.com>

On Fri, Nov 27, 2026 at 01:00:59PM +0100, Jose Nieto wrote:
> List clocks before interrupts, following the usual ordering of the crypto
> bindings.

Honestly, we don't do this for each binding. Feel free to fix all style
issues in entire subsystem, though, although this one here is way too
trivial. clocks can be after interrupts, unlike for example a bit more
important compatible placement.

Best regards,
Krzysztof

