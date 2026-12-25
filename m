Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203128;
	b=hZJnMoYffY9Ud9vHx9ud8NB2ckrzJUgdSxNPqBRUMVUHTEB31c9koiTQLo/2d39r73Ky
	 JFaTRhjFAEIQQADOLLL+EWgNz3uhGgN+Cm+geY08frZjXCISkIfzT2tByCcrZ7i7WPLDS
	 aMvZPVaJ2qDivwKsps2eZKHx9Ik/hcuIBthrOk+PhnhWi/rx+RsxoYJiFZddbwoPxorHA
	 wrsYP011x324YJAkPUIyrl2xjSx3fTdkuJ8Rt+vC+WwKqCbj/PsknodwsqYwSSeOcq4gy
	 3XNabOVOqYwv1ZAyWA2Lra5SATDK6VNGw/ig7HHE5NCoUQ7Crf2fhuNIsx5MfVqMgqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203128;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oG8gN3/KlEnU/Z0uMXOyeDCivg4cJib3SzKGLTP3flc=;
	b=wa76xUvQcG5gKNFTIhNQRnE632A7v15sQlOdc1Y88OBrYksybajLCtaHwyJWz8LyewQe
	 y1IR1jLRicOzPPMEQwEd0IevbogHhY2TWs3E7hFqPmauHZPBrnV5wQ18RQPUWxcQY3Lxk
	 I6+6kBxRDvs8QS/dN9WXEpy304BuEHTF2PTS9I6mOXl6ZBGGYSlLV2dXTq9eqPhFyaoSH
	 67M0Q1weMH76RL8XAhmjz/NJG4Dc/9I/EI0rKbPbmBNP46FxG5SMmKkT7DYMifDVEFlID
	 H1P80oGgBuaQQJWDekMDXIdHWdAmx55OxfMTEKwZ544YYHAIE6nRNMRMFqLOzinif4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=kF6J3JRH;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB47606A31F;
	Fri, 25 Dec 2026 12:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CB47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=kF6J3JRH
Received: from email.seznam.cz
	by smtpc-mxd-6d8fb8bb44-lmf29
	(smtpc-mxd-6d8fb8bb44-lmf29 [2a02:598:96:8a00::1200:713])
	id 1215db4dece169e7129b5555;
	Fri, 25 Dec 2026 13:51:19 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798203079; bh=oG8gN3/KlEnU/Z0uMXOyeDCivg4cJib3SzKGLTP3flc=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=kF6J3JRHfEAq6a8pDHAQtDtYYRrtJZ2I6R9lNRBEOSEEZT+3o9rxM5uPVYi13ZqCS
	 0EVZBoEhJe6xr88kU7Faa8VUr/FHE7KHKiXoHk8ilUUIVSG8IJgqMAVFsOV/4iwpkE
	 VUQlJAZhODgW0FoZS3EuG6PWZI4qPuCY8vZNBjwJvMso1E/DJ5pgUUyrkCevP+DPbJ
	 /Y9O8w++GUCEOJTboyB29NZsEfUO1QIGVYRz8p2a7KB4+zcYmxEUIYEcviFqEjiFJb
	 z3mqBiLkrISzy3Tg7TN8GHsbKXFjKBMwQDWcel29wx4W0v0wjOXLB+wGOmKS9utkIj
	 DrZc+QuCe907Q==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-bx6cb (szn-email-smtpd/2.1.9) with ESMTPSA
	id 2afa0755-0192-49cb-a910-1db4c8444eac;
	Fri, 25 Dec 2026 13:51:19 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Tomas Paukrt <tomaspaukrt@email.cz>,
	Eric Biggers <ebiggers@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>,
	Marek Vasut <marex@denx.de>,
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/6] crypto: mxs-dcp - Fixes and faster request processing
Date: Fri, 25 Dec 2026 13:48:31 +0100
Message-ID: <20261225124926.3025114-1-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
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

Hello,

this series fixes several bugs of the i.MX DCP driver and removes most
of the overhead that the driver adds to each request.

Patches 1 to 3 are fixes:

 - Patch 1 removes the hashes, as they return wrong digests for
   concurrent requests.
 - Patch 2 fixes a wrong CBC output IV of requests whose length is a
   multiple of the bounce buffer size and whose data ends at the end of
   a scatterlist entry that is not the last one.
 - Patch 3 does not allow unbinding the device through sysfs, as the
   transforms that exist at that time keep using the freed device.

Patches 4 and 5 speed up the AES path. The buffers are no longer mapped
and unmapped for each transfer, and the requests are started from the
context of the caller and completed from a BH work item instead of the
kernel thread.

Patch 6 adds the hashes again with a new implementation, which keeps the
state of a hash in the request, using the context switching of the
hardware. The hashes of concurrent requests are correct with it, there
is no mutex, and export() and import() carry the state of the hash, so
the hmac template can be used on top of the driver. Patches 1 to 5 do
not depend on it, so it can be left out if the hashes are not wanted.

Results on i.MX6ULL (single Cortex-A7), software, current driver and the
series:

                                      software  current   series
  cbc(aes), 1424 B requests [MB/s]        17.7     23.0     39.4
  sha256, 1424 B requests [MB/s]          25.8     34.6     61.7
  IPsec ESP, board sends [Mbit/s]         25.5     24.4     29.2
  IPsec ESP, board receives [Mbit/s]      46.6     24.9     53.0

The first two lines are measured by a kernel module with 8 requests in
flight. The IPsec lines are iperf3 with one TCP stream over 100 Mbit/s
Ethernet, transport mode, AES-128-CBC with HMAC-SHA256. The HMAC is
calculated by hmac-sha256-lib, which is the default. With
hmac(sha256-dcp), which needs patch 6 and has to be instantiated by this
name first, the board sends 32.7 Mbit/s and receives 69.9 Mbit/s.

The series was tested on an i.MX6ULL board with v7.4-rc1:

 - the crypto self-tests including the full tests,
 - a test module comparing random requests with the software
   implementation, after each patch,
 - concurrent digests on one transform from threads and softirq context,
 - IPsec traffic, also for one hour together with the test module,
 - injected errors and timeouts, also with a transfer that is still
   running after the timeout,
 - injected failures of the reset,
 - stopping the device under load the way remove() does it,
 - requests after a resume from hibernation,
 - lockdep, DMA-API debugging and KFENCE.

Changes in v3, from the review by Eric Biggers:

 - Patch 1 is new. It removes the current hashes and is meant for
   stable. Patch 6 adds the new implementation, as in v2. It also
   contains the check for the software fallback (patch 2 of v2).

Changes in v3, from the review by Sashiko:

 - Patch 5: After a failed reset, no result is trusted until a reset
   succeeds. A transfer that finished after the failed reset could
   complete a new request with wrong data.
 - Patch 6: The copies of the hash state and of the digest on the stack
   are cleared.

Other changes in v3:

 - Patch 5: It contains the reset after a timeout (patch 7 of v2). The
   message of that patch was wrong. After an error, a channel works
   again as soon as its error status is cleared, which the current
   driver does before each transfer. So an error no longer resets the
   block, and it fails only the requests of its channel.
 - Patch 5: The block is not reset while a transfer is still in
   progress, as this can hang the system. The reset is tried again
   later.
 - Patch 5: Requests are refused after a failed probe instead of using
   a NULL pointer.
 - Patch 6: The hashes are not registered on i.MX23, where the layout of
   the context is different, and the context switching stays disabled
   there.
 - Patch 6: A hash that cannot be registered no longer makes the probe
   fail.
 - Patch 6: The digests are correct also after a resume from
   hibernation.
 - Patch 6: The hashes are registered without copies and without
   CRYPTO_ALG_DUP_FIRST, as the device can no longer be unbound.
 - Patches 2 and 3: Added the stable tag.

Changes in v2, with the patch numbers of v2:

 - Patch 2: The hashes are registered also when their software
   implementation is built as a module, as the core loads it when it
   allocates the fallback. Because of this change, I dropped the
   Reviewed-by tag of Frank Li.
 - Patch 3 is new.

Changes in v2, from the review by Frank Li:

 - Patch 1: Added the Reviewed-by tag.
 - Patch 4: Added measurements to the commit message.
 - Patch 5: DCP_TIMEOUT is now DCP_TIMEOUT_MS, the value in
   milliseconds.

Changes in v2, from the review by Sashiko:

 - Patch 5: The status of the interrupts is read, cleared and passed to
   the work item under a lock, as both interrupt lines share it. The
   interrupts are requested after the reset of the block. When the
   device goes away, new requests are refused, the interrupts, the
   timers and the work item are stopped before the block is reset, the
   transfer in progress is allowed to finish and the requests that are
   left are failed. The first transfer of a request is started before
   the second one is prepared.
 - Patch 6: The hash algorithms are registered with
   CRYPTO_ALG_DUP_FIRST, so the core does not use the copies in the
   memory of the device. Messages of 512 MB or more are passed to the
   software fallback instead of being rejected with -EOVERFLOW, and so
   are empty messages. The commit message no longer claims that
   requests with virtual addresses work: updates of such requests give
   wrong digests because of a bug of the core, for which I sent a
   separate patch [1].
 - Patch 7: All channels are checked before any transfer is started,
   so nothing is started right before the reset, and the first error is
   reported. The channels are disabled while the driver waits for the
   transfer in progress. The block is reset under the lock of the
   interrupt status, so no interrupt of an aborted transfer is taken for
   an interrupt of a new one.

Not changed, with the current patch numbers:

 - Patch 4: On ARMv5 (i.MX23, i.MX28) coherent memory is neither cached
   nor buffered, so I tried input buffers allocated with
   dma_alloc_noncoherent() and synchronized for the length of each
   transfer. On i.MX6ULL this takes 8 to 19 % more CPU time per 1424 B
   request and 30 to 45 % more per 4096 B request, so the series keeps
   the coherent input buffers. I have no i.MX23 or i.MX28 board to
   measure it there. With the coherent memory mapped on i.MX6ULL the way
   ARMv5 maps it, the patch is still faster than the code before it, and
   the non-coherent input buffers are still slower.
 - Patch 5: The lock is still held while the data is copied to and from
   the bounce buffers. All SoCs with the DCP have a single core, and
   copying outside of the lock would need the kernel thread back.
 - Patch 5: The driver still waits up to 1 ms for the transfer in
   progress with the lock held. This only happens after a timeout, and a
   reset during a transfer can hang the system.

v2: https://lore.kernel.org/linux-crypto/20261220190011.313877-1-tomaspaukrt@email.cz/
v1: https://lore.kernel.org/linux-crypto/20261213231310.397182-1-tomaspaukrt@email.cz/

[1] https://lore.kernel.org/linux-crypto/20261214055008.542404-1-tomaspaukrt@email.cz/

Tomas Paukrt (6):
  crypto: mxs-dcp - Remove the broken hashes
  crypto: mxs-dcp - Do not submit an empty bounce buffer
  crypto: mxs-dcp - Do not allow unbinding the device
  crypto: mxs-dcp - Do not map the bounce buffers for each transfer
  crypto: mxs-dcp - Process the requests without a kernel thread
  crypto: mxs-dcp - Add a new implementation of the hashes

 drivers/crypto/Kconfig   |    4 +
 drivers/crypto/mxs-dcp.c | 1497 +++++++++++++++++++++++---------------
 2 files changed, 899 insertions(+), 602 deletions(-)


base-commit: b4ad2021a7c1b66188b13649a5b6c10c13dd6f56
-- 
2.43.0

