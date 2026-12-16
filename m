Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450410;
	b=5L4Zbw+Aq7RLNLhi5M0p6noxW3I310ea7I2xPGKBQjBsspz+ruldNceUOesVoLPGqrUj
	 0d9NscF25Ar5B2RziDwmw/PWJlppZh03pXsL/UCAAtgWL/ZZWMV799NtEPvryGP3jcOlc
	 vFIrryAaDAoUv44f+TfOkBW266r755THT+NFkyFVEdAllq93TQdtuEfEAvJhQwl+o2CMm
	 JiKdE9OdPDTTiy2RiUez/5k2zkYTxua++GHKPulvp84MczCcYMlSnf6mCb9m1jDCJgnxV
	 NZdPEGZZT7qgHhWPLBUK34gQacMGQUCMDSWwFi+YcCBqwJdeRSeYXYgW9YQUHRlKa6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450410;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=W2bO+J48F/F0mh2mJISP4wgW4kzQUCHIXvyDxJ66U4w=;
	b=t/33uLn5plGnxZlhVP6lNzNGdHh4nKEX3NDs72Ox0FHgGW9uIRu8Mxw88d9IciOPx6lD
	 NReBT1tzeTfL+RLLAKkamf+MxKgb4K5Awq/a7kKCYYVmxbwkUGnhmF/MMHhDb9NbANFKv
	 Kb6Z8D5hffNovvHwzAMdq1ScHrqS3HGLffcEMXQudspINpZk3dEnqrG/XlI7LpLmnvEvN
	 yShMmNKuIwOQ0zd8WZiuJoL6k3p+yFiCZHm+0SODrFw6WlEDTJKmAHMYYGbnVtKrcff+d
	 9W025NC4bYuWnhY+026CoOb5ntqg3CCmKBp3r4fSHPhidrfMNm9r77LAISAKAkAzltw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDXsJ+Fb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C452606A31D;
	Wed, 16 Dec 2026 19:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDXsJ+Fb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEDEA1F00936;
	Wed, 16 Dec 2026 19:46:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450410;
	bh=W2bO+J48F/F0mh2mJISP4wgW4kzQUCHIXvyDxJ66U4w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EDXsJ+FbMhIVWNlixDZGsaeCFxEooIOlsOqOP4Xv7DWgI7NUFoqc1RX5GRmnR+7DI
	 BzE/reEqyxd3xIZ/WsCDCsBk0bQHfA9V+fbIg/DMdLOUcABRtCczlcHCfJO1sKqrUK
	 kEcV7RGvfpQ7WxJ2AFECZpBEo/JA84zu3zDh3pQ+WpZN7Et+RyRuTgKP/vDWYZp0y5
	 J1WxyLNAzArLfT3oCviJBlGgObPc1SlsxxKUr+drghfzSl/01cBcIwImjw9TaKAufU
	 8Q6wVgzVD9ltlZMeWsjH7XLr7GWmqZopldN8PtpZDIU9PaRj+H0R+vJfoXdv98r+Vs
	 ZWEE+6XXdIoMg==
Date: Wed, 16 Dec 2026 11:46:48 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org,
	Lukas Beckmann <lbckmnn@mailbox.org>
Subject: Re: [PATCH] lib/crc: tests: Test longer lengths up to 1 MiB
Message-ID: <20261216194648.GC2008@quark>
References: <20261215065020.567530-1-ebiggers@kernel.org>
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
In-Reply-To: <20261215065020.567530-1-ebiggers@kernel.org>

On Mon, Dec 14, 2026 at 10:50:20PM -0800, Eric Biggers wrote:
> Previously, crc_kunit only tested lengths up to 16 KiB.  This left
> chunking loops for larger inputs untested, such as x86's 32 KiB
> kernel-mode FPU sections and powerpc's 32 KiB MAX_SIZE loop.
> 
> Increasing the max length used by the CRC_KUNIT_NUM_TEST_ITERS fuzz
> iterations could easily do that, but that would increase test runtime
> linearly and reduce testing of short lengths.
> 
> Instead, increase the test buffer to 1 MiB and add crc_test_long(),
> which specifically tests long lengths.  It tests lengths around the
> known chunk boundaries as well as a few random lengths.  It computes the
> expected CRC values incrementally using shorter lengths, which are
> already verified against crc_ref().
> 
> Also add longer lengths (64 KiB, 256 KiB, 1 MiB) to crc_benchmark()
> while keeping the benchmark warm-up chunk size at 16 KiB.
> 
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>  lib/crc/tests/crc_kunit.c | 106 +++++++++++++++++++++++++++++++++-----
>  1 file changed, 92 insertions(+), 14 deletions(-)

Applied to crc-next.

- Eric
