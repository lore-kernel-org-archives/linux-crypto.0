Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058044;
	b=pR4cJtN6DKueU/9TrrBlWeYiVqKHcfFH8JO/pc8qj2a/r4ndZ+Vw6LihNV/zNcp/CoWE
	 fwpRC/MrfB86n6fEmEqEjfWt1OR7hSQEqFrXep2TEi/bNvSpK6n7jwzNzAfp/lA/vOhsr
	 fuDMKsy4PYkYI+AgAFGsPXGNaQi+G6tcD6tNUcaSd+pwMoAOtiUhh4h92G0K/1uwi+O7w
	 xLyq/9OOT1J1fnMUdU4pnmfaMisCnTrZgMfpaBN/jp7JjFcgFsJrfpGWn/OQZ7/OHV3i8
	 uVSbGSgkQq1o3aQYCZnW1esV3Ks89/g88PoH8m30agAJKPHDv6dmfWv6Xsgceulscsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058044;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7RIaQOSNeLHvyTcguK1qW6/xtLOgWLsaBSa2pMxGexk=;
	b=z2WQl8tI2CZK4avQ/OZs9DftXw6BiK8CZZEg2mwM7YPABeiZrIzMy96IWFWrVzMb8geT
	 Hct2628ldIn+zFY3t2fwT+QAwR/DO4MMasc61WjYGd/8EYx3CwZZNIaJCA9K0dzlXqiv3
	 ZUDFpUBjMPH9FaRDAY3rz/waU6xSZ+KajlsG3ul4B2Cslet8kEoHVTlKJH/CeifMVWSaF
	 mnen3EwCc3XToGyyAeniZ0WK2tmMplBMGfwg+QIjeKzbZsZNwOLrGov+RzOi45DWfOsGG
	 DN/laAbMdWJlDnTlmpMKkU53K39AozOy4gAsMs87Y4VdOecLBUNoLunrn2omh/s6OPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V/ocQLzt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DA6606A31A
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 20:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/ocQLzt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4EA1F000D9;
	Wed, 23 Dec 2026 20:34:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798058043;
	bh=7RIaQOSNeLHvyTcguK1qW6/xtLOgWLsaBSa2pMxGexk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V/ocQLzt5OIZe89cuVXsfe0vwdK4/R+w0l8m4gW5rsiYC91N7tpvWDQfyGvvKJTEJ
	 B60UWxMcuOWIDEzdXVVfVtF4dVOFVgLSg2fb9jVTgQalfk9Q3SuiMzPHqU/ZqmcQi4
	 cE4ORak6XbpeiikH8IaKmUGvKNsTqtOccTpvZdws4AhDq3TIGpLa1OagKPmtaebhZK
	 2/EfkXxN3nlkkLZMT5U6M2xg3y7NPWMuN2vaF2wLw8Q9G74YqKTBb4Zkp0uz5WQ4C/
	 mbJ+BGkcLp/lPBD3QC7oQn045wqLDu3/90mahMFV3JQoSXf3NJujR0DtJ6qKgAeGqU
	 JYr+XRhorEhXQ==
Date: Wed, 23 Dec 2026 12:34:01 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Shreesh Adiga <16567adigashreesh@gmail.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] lib/crc: arm64: Replace rev64+ext with tbl for reversing
 bytes
Message-ID: <20261223203401.GG6642@quark>
References: <20261220133943.1347593-1-16567adigashreesh@gmail.com>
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
In-Reply-To: <20261220133943.1347593-1-16567adigashreesh@gmail.com>

On Sun, Dec 20, 2026 at 07:09:42PM +0530, Shreesh Adiga wrote:
> Load the bswap_mask vector with contents [0xf, 0xe, ... 1, 0] and use
> tbl with bswap_mask like x86 does with pshufb for reversing the bytes
> of a vector to perform equivalent of rev64+ext.
> 
> This improves performance for 4kB input size and observed around 15-20%
> speedup on Cortex-X925, X4, A720 cores using userspace benchmark
> for the same logic.

Could you clarify whether these results are for the p64 path, the p8
path, or both?  It would also be helpful to test smaller input sizes
such as 16, 64, 255, and 512 bytes, since this adds prologue overhead on
every call.  If you can run a kernel on that hardware,
CONFIG_CRC_BENCHMARK in crc_kunit benchmarks a full range of sizes.

> +	// bswap_mask = {0xf, 0xe, ..., 0x0}, the tbl indices for reversing
> +	// the bytes of a vector. The first 16 bytes of .Lbyteshift_table are
> +	// {0xff, 0xfe, ..., 0xf0}, so load from that and clear high nibble.
> +	adr_l		byteshift_ptr, .Lbyteshift_table
> +	movi		v8.16b, #0xf
> +	ld1		{bswap_mask.16b}, [byteshift_ptr]
> +	and		bswap_mask.16b, bswap_mask.16b, v8.16b

Since crc_t10dif_pmull is expanded twice, movi + and adds 16 bytes of
.text to save 16 bytes of .rodata, while adding extra instructions and
latency to every call.  Did you consider storing a dedicated 16-byte
.Lbswap_mask constant instead, or did reusing .Lbyteshift_table measure
better due to cache footprint?

Also, if you keep reusing .Lbyteshift_table, please update the comment
above .Lbyteshift_table to mention that its first 16 bytes are also used
to construct bswap_mask.

- Eric
