Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797121370;
	b=rLxwW9YfQjU4zT77lag9NVG6FIoKRanOH31S2YBAIunlQRQwaUTK3nu87KFj8l4DhdK0
	 lSORO06F+eAXIZrPf9eGqB1WEz72iaNbwqaGoyPtt4LaprSREv8sONnE4hnizvtHBgKKY
	 /8atxe79OFbIJITl75eTMxXgdIzidiy6hnOKi/5HBqt4wNRPtKAk3GBSwhrppPzQ62OUu
	 VfCEWhHd9UegSV/J5Vh0pb1vBWHxDJlh0FyxWlj53WpQkwGVev1YJIxhm/0Yc9IBbWjYC
	 m6v+0QzbKUtIqd4GEA/KnLANZY2Q2MCr+O7J5b4S3hhLt78jvKHzBBbCs5uMBQFVzWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121370;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4LW6tYpbl5KHeTSMdRMVBmXasAHO8r225UIccp+6eoA=;
	b=J/d2Bs1Ft2MRQt7lwPd5WzyOuBtIWqdiWx+gvW90LBbzw2/XDHvmSfZQKXJnyRcArJ9P
	 v4zE4fCMxiYQsISiCccY85zFr2TiuhbTX0uKETLe52XUyzeauM+pfCSSnJVhNxHGjiNYu
	 YvjXEm+eo/Q4bKcfEW4wLVJUBE2c01AdhpIHWTA/RIKxoK6eM8zls5GsFK+gqRsoCnW7q
	 M5hBlqZ/AAfAegXpVCZBlxbUrjkCS+eZWSetGkLdyW6zcj8sNHa+XBOdw8WYDj7eNdz1Z
	 JlSCYHhctYJHQR34rgPdrVkbVe15KvqwzCHj6j5fc6SKFkeQAEbaO0rQkzb2249ttnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sh9mUeRO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BA8606A32C;
	Sun, 13 Dec 2026 00:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sh9mUeRO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC3AD1F0156B;
	Sun, 13 Dec 2026 00:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797121370;
	bh=4LW6tYpbl5KHeTSMdRMVBmXasAHO8r225UIccp+6eoA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Sh9mUeRODG5hglVSzlxbW11tnUKYhpnIGhFeDGzKfjzzr0L+Gl40ObzbuYA0QBuxm
	 Jv9GCYRfL1j0xT3yySBq5tUrzv+IicxangsrvTdxyV7ko3OaddN/tBI3CcfD7BQfNA
	 gWecEUdqhP6nBXSsvbCKIgp9+U24ISgsq1TEpjDX4z10M+ljoZwEhpva6MJdnHLrbF
	 6aHPJ0zfj8OWbAuYXHo64yT32Ke3JFwdihJeIY/qehx3aCqsjg3W1XtCp55ndSVL7x
	 QdhJ1o3VenP+E9/5b3adylylSeP93EsD2Bul5SEUDGnXPSuLGrmaByh1SB//Z5Ak8w
	 WG6gpnKLGrh6Q==
Date: Sat, 12 Dec 2026 16:22:48 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: aousherovitch@rambus.com
Cc: Saravanakrishnan Krishnamoorthy <skrishnamoorthy@rambus.com>,
	Joel Wittenauer <Joel.Wittenauer@cryptography.com>,
	Thi Nguyen <thin@rambus.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-crypto@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v10 0/5] crypto: cmh - add Rambus CryptoManager Hub core
 driver and AES
Message-ID: <20261213002248.GC114276@quark>
References: <20261201-cmh-b4-a-v10-v10-0-400aeae79195@rambus.com>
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
In-Reply-To: <20261201-cmh-b4-a-v10-v10-0-400aeae79195@rambus.com>

On Tue, Dec 01, 2026 at 02:32:46PM -0800, Alex Ousherovitch via B4 Relay wrote:
> The Rambus CryptoManager Hub (CMH) is a hardware cryptographic
> accelerator accessed through a mailbox-based VCQ (Virtual Command Queue)

Is there any evidence showing this is actually useful, compared to just
using the existing well-tested and supported CPU-based crypto code?

In almost every other case, offloading the kernel's symmetric crypto
operations via drivers/crypto/ has been shown to not be worthwhile.
Most in-kernel users of symmetric crypto do not use or support this
obsolete style of offload at all, and the existing drivers in
drivers/crypto/ should be considered legacy at this point.

Is there any demand for this patchset from actual users, along with
benchmarking of it vs. the pre-existing code in a real use case?

Note that at least one of the claimed use cases (dm-crypt) does not
actually work with this driver, so that must not have been tested.
Earlier versions of this patchset also falsely claimed fscrypt as a
user, showing that another claimed use case was never actually tested.
Some of the proposed algorithms like "ecb(aes)" and "xts(aes)" are
effectively dead code.  Two other users, SMB3 and Ceph, that could
theoretically use this driver via "gcm(aes)" can pass messages > 1 MiB,
which this driver actually fails to handle correctly, showing it was
never tested with those.

The driver also has a lot of overhead, such as excessive memory
allocations which can fail, global spinlocks, and global kthreads, in
addition to the usual overhead of going off the CPU and then back again
(DMA, interrupts, etc.).  So any hypothetical use cases like IPsec are
likely to encounter issues too.

There's also an idle 200ms watchdog timer, so this driver keeps waking
up the CPU and wasting energy too -- even if the driver is just loaded
and then never used for any crypto operations.

There are a lot of indications that this was never tested with *any*
actual in-kernel user, besides maybe the crypto test suite.

There's also been no indication that this driver would work on any
upstream SoC -- which is a requirement for upstreaming too.

This hardware may be useful in other contexts (e.g., firmware, secure
boot, or hardware-isolated key storage), but that does not mean it is
useful to expose it through the Linux kernel crypto API.

To be clear: I mentioned a few specific implementation issues above for
completeness.  Please do not send a new version with just a few
implementation tweaks or fixes, without addressing the core issues about
whether in-kernel users actually benefit from this driver and whether
the driver can be used on an upstream SoC.

- Eric
