Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338808;
	b=TdDoaBeOSvLS7icVbkjKtP7JdkX5xqD7UQx9Fqs5dGuqS/g2aAW1C3Q9jKIu8pdRbDXH
	 t+SenjBZiRIf69fZH9jhOagouM7Etpm/nBKbsFWkttxOzakXp5suNE1WisOZfQiGa9gSB
	 2GMqLymHzqpTq9Rc7sEeF3wxqhB0RI5u+hs5KBWopHwRaydjR+2LAPsHJsmZ8jLUARGCl
	 LNY3A6eRkJGmRF+8oYLAFWULlONb1cCA0YBBenAxc7M9CY0pMmX1fX5VH6nRAyKCVmGO+
	 E3VXMibOo8RTwGr8z/62Vxf7nKQwAozxnMJnSpAwmohSf+mTIGcBsPPbwAYN/o1dTEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338808;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qSGHGDeoD2T/3p93GZKKFHa+Kcthm/jQLn1sVSZthmE=;
	b=JFU+yszR3NDQO/UVUWy1sTnYVwFDQ5HsxtoOy/NXC6TTc5JGD20vKFFUUsne/Pqs/ve/
	 rUTf1piYu3F28fMrEKoWBuAK6+Ereb3IFeWjRfRXGfp9q7hh6k5hhf8HG73bjERcXv0zJ
	 +I1xGsgiIityLiC4xUp5S8WaSO0wXF/liSOmxfpqy9SQ3R9N3HVu8AZ0fnVRyGOjEHJ3D
	 rLDI2WwLEscwp9suQHXZOVXoHwexNcLL5dQcxfAa9bw4/41gJTBe6M+Wnja/YlkKkCYDn
	 RUV39d/LX/vSHzd0bbVBxDfZ7kex6d+SxbTKa2eLmmKxIfYLL+ZqNxykzt1yPvet+fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kiqc2Zt9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59903606A322;
	Thu,  3 Dec 2026 23:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kiqc2Zt9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2AAE1F000CE;
	Thu,  3 Dec 2026 23:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796338807;
	bh=qSGHGDeoD2T/3p93GZKKFHa+Kcthm/jQLn1sVSZthmE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Kiqc2Zt9LSTfAVZOcv5+yjAAgcouWSE1OCIpQgi5qsh4lNR6OrSPzrtoUK0/W7S1z
	 LpDyFivzBHT+UkYUYoEQ034jJjXMXPVNbwmyHoMAlBbsYKuTTd4/UHhKR0v69p4pdK
	 R704FbUrCJWlWacJC4YIlCJrQdXnFsdDeI29DU3HRWraWKH/rzFZgTdLy4QBcIzBiq
	 KvnfRla1BJA7awYxdxY9/DTkyxjnagRMXjheuvcPPNErOZBbs1THhsGuPdpQQTXMma
	 eS0dfaFZdpcSki9xvZ1ox86WRvI+EWY3Fo2VOPXVcHQdJnSIEUX0lUBCFgSYs28F2U
	 VxzG+hjug/yaA==
Date: Thu, 3 Dec 2026 23:00:05 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Bruno Meneguele <bmeneg@redhat.com>
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	herbert@gondor.apana.org.au, davem@davemloft.net,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] crypto: algapi - add REQ_VIRT to shash/scomp type
 check
Message-ID: <20261203230005.GB601100@google.com>
References: <20261203223149.71733-1-bmeneg@redhat.com>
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
In-Reply-To: <20261203223149.71733-1-bmeneg@redhat.com>

On Thu, Dec 03, 2026 at 07:31:49PM -0300, Bruno Meneguele wrote:
> Considering shash and scomp algorithms always carry CRYPTO_ALG_REQ_VIRT, add the
> flag to the type for those two directly, so the check validates every template.
> 
> Fixes: 9d7a0ab1c753 ("crypto: ahash - Handle partial blocks in API")
> Cc: stable@vger.kernel.org
> Suggested-by: Eric Biggers <ebiggers@kernel.org>
> Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>

Acked-by: Eric Biggers <ebiggers@kernel.org>

- Eric
