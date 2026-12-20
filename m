Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793278;
	b=clZPmHfEZRUjPoJNyRF77hzv8hoJ7+ZgpX5UmP9+HdVXrSPcJF/iqvXEFd4o2LEy1SAj
	 S/e1nq8gO65Eu2Kndkzgzy9gGbNRlXCtTBwTg1pbMwfPdCr0HVUmfrVr5ZywDWYXoMNOV
	 2tCghRZD6RBm2giWZcS+wSSgmSlk5ae9RNzViA2iLSXOJKz4TDtWgJ5fofLOSAXxDXuh3
	 WaogeS8qWjas6v9Ye9x7RyOFCkUA2Xy6QvPrnl5cqky6q8SrQXwAOJRYifD/AFvh5HlAU
	 Kjg8n7weQnrquc5Yc/gz5lAqdqIRRhLVSn++/kYp89xsCmuWp+h/inxomwj2V8HrdpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mv/EurxyGRBiHhuLXa5BLtLppgegKY+5HBWLjI0nw24=;
	b=gZWJKQ8slB0pOsebcydGu36SavUhpk4W7J7V7vXXpYa0Ae5lWM5CzxDSV2rlihHi3QXg
	 h94bXtfJr/2ic4ub/PTvj7Dq9KLo29dZxc0DrDfqOspNdygMu5iMFxzspvGXPnCu4TRKR
	 p0gEHJC7Ic/ekUvQDT3JMbInMlIoBjcaE9F2hvyNvTEZGLo1F8W4Nylw6Pt/74gyb9YSc
	 OIt/F2ig3pQDDLyF32X4GSzjuMKhJoFSAblzH6gdzCCCvgVLTzg5dF5H1ZUxm6lxFhiP1
	 0VkpGgKxWd+AKsNhsZ5D9XsmHajlrr9su9qX43kxJx5FXEOTqeIuODGcptX08IZ6Dxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=lbVvZWCQ;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21ADE606A334;
	Sun, 20 Dec 2026 19:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21ADE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=lbVvZWCQ
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-5nwbq
	(smtpc-mxd-64cc55b57b-5nwbq [2a02:598:64:8a00::1000:a10])
	id 4d6fca13b39b78b94de1440b;
	Sun, 20 Dec 2026 20:00:36 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797793236; bh=mv/EurxyGRBiHhuLXa5BLtLppgegKY+5HBWLjI0nw24=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=lbVvZWCQ7DTCWlN+n2/TbL12yUfc5DhKSzY7OvTqrO4ELOW4beAIal0z4NdkpyS3W
	 XKoXSEChDtJnLCU9Q8wE3P86Aavx8QYnfiB9wezPbkRhG/pDxOggBH/RjmEtRt0AGr
	 MuNyC5Zlh37DkTCak6ciLIHl65fW3MvozMdbUqXlTKbnziX/8tWD3ExUf4wRGHY17b
	 QcuEDrs/S21rfo3aL9Ob0e6JkfY1gnYKoID+y7ObGMihBdEGTcc7PJCk2eZdyVNtUC
	 E4/TqLi7Is9WRu8NUel4DWBkkTgjfuRRVeslmn1apZSjZmu5ndmc1LzrDiBSB1/+R7
	 spj3msNWUrVSw==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id 78d5b361-6092-4762-a3af-543263e324bc;
	Sun, 20 Dec 2026 20:00:24 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Tomas Paukrt <tomaspaukrt@email.cz>,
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
Subject: [PATCH v2 0/7] crypto: mxs-dcp - Fixes and faster request processing
Date: Sun, 20 Dec 2026 19:59:58 +0100
Message-ID: <20261220190011.313877-1-tomaspaukrt@email.cz>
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

Patch 1 fixes a wrong CBC output IV of requests whose length is a
multiple of the bounce buffer size and whose data ends at the end of a
scatterlist entry that is not the last one. Patch 2 stops registering
the hashes that cannot be allocated, because their software fallback is
not built. Patch 3 does not allow unbinding the device through sysfs,
as the transforms that exist at that time keep using the freed device.
All three are independent of the rest of the series.

Patches 4 and 5 speed up the AES path. The buffers are no longer mapped
and unmapped for each transfer, and the requests are started from the
context of the caller and completed from a BH work item instead of the
kernel thread of the channel.

Patch 6 keeps the state of a hash in the request, using the context
switching of the hardware. Currently the state is kept in the hardware
and in the transform, so concurrent requests get wrong digests, update()
takes a mutex in atomic context, and export() and import() do not carry
the state of the hash, so the hmac template cannot be used on top of the
driver. The patch is large, as it replaces the hash path as a whole and
moves it to the request processing introduced by patch 5.

Patch 7 resets the block after an error or a timeout, as a channel does
not recover from an error without it.

Results on i.MX6ULL (single Cortex-A7), current driver vs. the series:

                                        current   series
  cbc(aes), 1424 B requests [MB/s]         23.0     39.4
  sha256, 1424 B requests [MB/s]           34.6     61.7
  IPsec ESP, board sends [Mbit/s]          24.4     29.2
  IPsec ESP, board receives [Mbit/s]       24.9     53.0

The first two lines are measured by a kernel module with 8 requests in
flight. The IPsec lines are iperf3 with one TCP stream over 100 Mbit/s
Ethernet, transport mode, AES-128-CBC with HMAC-SHA256, where cbc(aes)
is provided by the driver and the HMAC by the software implementation.
With hmac(sha256-dcp), which can be instantiated since patch 6, the
board sends 32.7 Mbit/s and receives 69.9 Mbit/s.

The series was tested on an i.MX6ULL board with v7.4-rc1:

 - the crypto self-tests including the full tests,
 - a test module comparing random AES and hash requests with the
   software implementations, after each patch,
 - IPsec traffic, also for one hour together with the test module,
 - injected errors and timeouts, also while the device is stopped the
   way remove() stops it,
 - lockdep, DMA-API debugging and KFENCE.

Changes in v2:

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

Not changed:

 - Patch 4: On ARMv5 (i.MX23, i.MX28) coherent memory is neither cached
   nor buffered, so I tried input buffers allocated with
   dma_alloc_noncoherent() and synchronized for the length of each
   transfer. On i.MX6ULL this takes 8 to 19 % more CPU time per 1424 B
   request and 30 to 45 % more per 4096 B request, so the series keeps
   the coherent input buffers. I have no i.MX23 or i.MX28 board to
   measure it there.
 - The lock is still held while the data is copied to and from the
   bounce buffers. All SoCs with the DCP have a single core, and copying
   outside of the lock would need the kernel thread back.
 - The error path still waits up to 1 ms for the transfer of the other
   channel with the lock held. It only runs after an error or a timeout
   of the hardware, and a reset during a transfer can hang the system.

v1: https://lore.kernel.org/linux-crypto/20261213231310.397182-1-tomaspaukrt@email.cz/

[1] https://lore.kernel.org/linux-crypto/20261214055008.542404-1-tomaspaukrt@email.cz/

Tomas Paukrt (7):
  crypto: mxs-dcp - Do not submit an empty bounce buffer
  crypto: mxs-dcp - Register only the hashes with a software fallback
  crypto: mxs-dcp - Do not allow unbinding the device
  crypto: mxs-dcp - Do not map the bounce buffers for each transfer
  crypto: mxs-dcp - Process AES requests without a kernel thread
  crypto: mxs-dcp - Keep the state of a hash in the request
  crypto: mxs-dcp - Reset the block after an error

 drivers/crypto/mxs-dcp.c | 1457 ++++++++++++++++++++++----------------
 1 file changed, 858 insertions(+), 599 deletions(-)


base-commit: b4ad2021a7c1b66188b13649a5b6c10c13dd6f56
-- 
2.43.0

