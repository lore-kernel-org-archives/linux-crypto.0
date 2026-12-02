Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219331;
	b=znPI3HmUgi+ELNHiYjMVpE3/Cs1QqxUwkHB/OvRIncSLA3kJeOp9ao23APGBVVEOS+4q
	 V1nQkFCwm0BThQ18CzhANel4ZBGrAxeIHOtrgXf5+hKopdh1HUiq7J/PEw466bOtyy2Gf
	 BfM4+empM1OGmZS5z6FMlyJ7ksp9/lKTGWpduKx4y4hBitP95sJsX2swqN69UB6n9914B
	 VUzYUlykGi9E8VNd5MQrys5VDFVAQYLWew15LV1M6kwPYgXQZyz+URi+V4BTA9PPtWDs3
	 Q6xhxh7ZBeUqK6G/U3z9C3rjDky7u9Jj3c8aP98xiErolTR/gsYaSEM7h882f9W4Pig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219331;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hNe2WncWjy+bUWJMch6g7qk4ZTkJoB56EUKynMKqbh8=;
	b=4HuhYyBHvifNzigQvjIP9v6esXn4v/18Vaz12wbkjCugz+/C24dqiJuwpaeihm50RAHu
	 ZhLfHNkJlCROGDIoPw9j7MkpFBW+8THpxZhCtJ1Y1JNRdOfu9lCN1LRQrC6+ey8GYE248
	 zMKRMTWNZONFNlfXWUqb0sSHgKDq8RQBlyY9V7xUjJZz7AgTjMKUkCMiu3oZ2PPOFNl/X
	 ByDtx6GC7nGJvSWTtuS/Izpdx1da6qeESWmqxcxUGWQHIu4xpc6OZGqNU/SRqVjTT3sZ8
	 LErSVXBXAFyw2pV86iArSP8gh7UQQuoFdpL1XjHBjnJVmznEgSkIIy/AnQwAMmSy4uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgi6Qmyt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E15606A31A;
	Wed,  2 Dec 2026 13:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgi6Qmyt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F0201F0089B;
	Wed,  2 Dec 2026 13:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219330;
	bh=hNe2WncWjy+bUWJMch6g7qk4ZTkJoB56EUKynMKqbh8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lgi6Qmytfb5Q1KojCrD8wvVZfMMKkCr8dH0a+X76lAZKFJJ7V5pXxKxdd/ysENK17
	 EE0+WNhTfV1tTWSkBaX7GzOzqpQG7dERuYSgzEUM6UO/TBQoooheEzwMDoz4TYf6JT
	 SSNf6rCFhJ6riy8/QtVHT3J8JnR4JUGICDRInZNR/J3KDtcNOOqbVELE+N1smKK6Rv
	 zRnp6WSsSbGRZAcxBFYMXungwN2IU+nVGtiz4Avh7Ii1KmSklo9QWADmxJhvq+uQ9v
	 mxHH2tUBfrDWJtvwg+ZX74t+UYaKlAeEVZiKFWjSJdBE4SNCIDNd3GqFvXeSr7NFJL
	 xhPhOlDSUeCgQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Sam James <sam@gentoo.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>,
	leitao@debian.org,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	linux-crypto@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y] crypto: nx - fix nx_crypto_ctx_exit argument
Date: Wed,  2 Dec 2026 08:48:15 -0500
Message-ID: <2026-12-01-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128-nx-612-v1-1-7610a67512f3@certik.com>
References: <20261128-nx-612-v1-1-7610a67512f3@certik.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> [ adapted to 6.12.y: pass the skcipher tfm to the legacy exit helper ]

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
