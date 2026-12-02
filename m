Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232218;
	b=NH/Nl8zDQif3AEspR0I3Vj4CvPRnemxPOaCT+Zux1PFCnz/I5jbzgYij56mZCRHuncbr
	 8EHRMFFOe84dl+BDFgQ7Fo21274yBjJd/0BEa5hkymZMui/2TjrEi9pVlZDrmdUk8O6q5
	 qEIuandYt9BgdsvXKraKfKLY8gZNf0RRBQ7fgPkoLAL/1CNslmJ8HGESjLTGAUaqxtMNo
	 dVQsFHGKjixDyrNPF8L6MDbYNmfyUmHy7WsnG/kUtlbcxNB44A+nwAvftAxgvWhvLWICE
	 WdHczIjnH1IHvz7KEtAbtkFaIlSTeeGWFIVFglD+8N4CLoESD2SAIaaQoPx13u2LOfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232218;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uqD7DasrEctYwQWIBga8yxkb0QtiF1LERh97BNwpew4=;
	b=0aqgqwZbTKVbIZ1drWEL+3mp+uWv2Qd3IYZzLi249Gvt3bF9MBbW7PLEJtocer3BR8tZ
	 ETwPBNm5DYGNmkpBNQWZIBLagz3a8TTDKpewtQhbm9c4azvUuHi4Z/zyD0vZjcIfvoJlG
	 NIBuwMhOnPg6EsOUjEHOE5hMCKWFz3PG7Wcd9DSKxtXgihFMEDk8vX07Oftndxjv8xpi2
	 hxC0PGHZkAcZPoycK+gIMIb0krnyATPLRF9SKJZ1X+ttVY23DIsyFlpGhEoH49eKRQV0m
	 qo5tdNJb2a4Hta577DvnabnP+004i+JsiyQ0NDmQ+n8QtZyYV9aT60sQdIEZDf50zyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJwwFSK2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461B5606A31A;
	Wed,  2 Dec 2026 17:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJwwFSK2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F1271F000C1;
	Wed,  2 Dec 2026 17:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796232217;
	bh=uqD7DasrEctYwQWIBga8yxkb0QtiF1LERh97BNwpew4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gJwwFSK23o0EAErBAMqC6aBPqiC0q5zD/eWSsw4QTRwrkXZz+lKUugIhMOIQAHJFe
	 oGTxJblR5AYlsN37jPwHbcfqvvh7OMEr9SxdiYfnxkRimDjZBG+l9y8jfgb38klUdx
	 kLfmE71JRxzobtBGVMqKXmE7pfNxfeZf3oUOAbfuCfUgXNdgSosHNhzUGNrtnvI9LH
	 7hLuZGCqFaiOMag2SFChos14HePLJ0AN99GMLviSAgWj7/5pRPSNtV4e/sE298hmVO
	 y/tJPj4gDT8VmiO/+ksYsZSpe8un93su13ZYP2KFp2SRsJqi2tV7l5VRitQD5QfeXv
	 1Aphp+NS86BhQ==
Date: Wed, 2 Dec 2026 17:23:36 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] crypto: adiantum - Use the ChaCha library
Message-ID: <20261202172336.GA338490@google.com>
References: <20261202065022.46893-1-laveeshb@laveeshbansal.com>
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
In-Reply-To: <20261202065022.46893-1-laveeshb@laveeshbansal.com>

On Tue, Dec 01, 2026 at 10:50:20PM -0800, Laveesh Bansal wrote:
> This series makes adiantum call the ChaCha library directly
> instead of going through a crypto_skcipher child.

Reviewed-by: Eric Biggers <ebiggers@kernel.org>

Thanks!

- Eric
