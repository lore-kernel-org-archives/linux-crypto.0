Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009331;
	b=L2l50kAFKPlPAUUfY1iGqim4XXlZKAjJWq/81z00dauCE6SAWOvXPjtLsh03owEsr88J
	 DTBWlf4+gD2SiuIUEhhX/nlkRJjiQu0A12OA/pXTY9o2bd5P4YniXa1hATALVvUWmGoSf
	 mEpVdVxFII9PJuskaR5pF5hCKL0Bqwue5+XRzrgSG9XcSopFPX2lvHGXPj0v5OWFoZpgY
	 pXaL0Mo3jroKrO3pB98mSZVP1pvoVSZOGmIKAWgNMaP+usU8VHXL5WrKX8PD4Hx9uWOi+
	 rvzJID9QFuVDD4d8Mu2el6oqtfy1wJCS4uh6dK9NCFERbOpIfspdV1qVDlE1hJ0cAJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009331;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NWtxNyXyoRhkOND5DWfhfbHPprg517Pybb/6aX3LYCw=;
	b=xFmop/ilu+TBordKjktUUy3hNdfD+cRWvJ74L480rokUlyS/6Mb6emxG06KusO/nlT36
	 b9fs8liNEQVUEh0yO5KGNJaHFUbktvPdtNMq4HNvnlqPa4LAKwLIUp9UXTR3iHJ0chuV9
	 +9B+F7kGv8NPQH0zsrRdnzBfdm0A7dbIhErHi36aGhSQQtSnMkcmoWTTtSuNdi24kjD9p
	 YF3QeCsxVneKUapmzaBpNW1rLzvq3kbsNFPiUGJHOBdh+3EjygC8MhMDU3TunJUdmQR9y
	 oEyLhlJD5qkVKeL9H1oiCqVU2moimAyH1yXkOkAjUKDEPSMUDwUgnLTI/s6pfbSUZpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIv8IeK7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33D1606A31D;
	Fri, 11 Dec 2026 17:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIv8IeK7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1B961F01568;
	Fri, 11 Dec 2026 17:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009331;
	bh=NWtxNyXyoRhkOND5DWfhfbHPprg517Pybb/6aX3LYCw=;
	h=From:To:Cc:Subject:Date;
	b=cIv8IeK7hmmHGnEFe0sRlLwqJDU7RsvK7+VAlSQXqqzqh+yXWSNBCWeRXCjW6Hvix
	 05tBbDZrLvtLHMGUEuOxANOsFEwPSvkfPMvbKdcQCACK2DIZeEJ2VxU9mWbprUFoX+
	 U/J2LDnE2AQjfLOC1St4PPIDpM1GcPdvEhyXfior/BwPqK29TFLnx507FLEQZhZg3w
	 LSRth27kUDqRk27J4HijI/kENXjoC2huto6vXai+BOIbSkOMfWGeYncLJYVBuYjnYy
	 DaD0n1zu/CNNddqw5Nh/m4HSujA5XB60zXa1AnGGXLHYHs5MJx2l/oKCz8s1/KFzhG
	 iLBPcWhGZJNqQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	=?UTF-8?q?Horia=20Geant=C4=83?= <horia.geanta@nxp.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Brijesh Singh <brijesh.singh@amd.com>,
	Bulent Abali <abali@us.ibm.com>,
	Changwei Zou <changwei.zou@canonical.com>,
	Dan Streetman <ddstreet@ieee.org>,
	Dhananjay Phadke <dphadke@linux.microsoft.com>,
	Evgeniy Polyakov <johnpol@2ka.mipt.ru>,
	Gary R Hook <gary.hook@amd.com>,
	Haren Myneni <haren@us.ibm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Joel Stanley <joel@jms.id.au>,
	Johnny Huang <johnny_huang@aspeedtech.com>,
	Kim Phillips <kim.phillips@freescale.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Neal Liu <neal_liu@aspeedtech.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Pankaj Gupta <pankaj.gupta@nxp.com>,
	Paul Louvel <paul.louvel@bootlin.com>,
	Robert Jennings <rcj@linux.vnet.ibm.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Sahil Malhotra <sahil.malhotra@nxp.com>,
	Seth Jennings <sjenning@linux.vnet.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Thara Gopinath <thara.gopinath@linaro.org>,
	Thomas Huth <thuth@redhat.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Tudor Ambarus <tudor-dan.ambarus@nxp.com>
Subject: [PATCH 00/12] crypto: Fix DMA mapping, bounds, and error-path issues (batch 2)
Date: Fri, 11 Dec 2026 17:14:07 +0000
Message-ID: <20261211171522.144882-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This second crypto batch fixes twelve DMA-mapping, bounds-checking,
buffer-lifetime, and error-unwind bugs across crypto drivers.

Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: "Horia Geantă" <horia.geanta@nxp.com>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ashish Kalra <ashish.kalra@amd.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>
Cc: Billy Tsai <billy_tsai@aspeedtech.com>
Cc: Brijesh Singh <brijesh.singh@amd.com>
Cc: Bulent Abali <abali@us.ibm.com>
Cc: Changwei Zou <changwei.zou@canonical.com>
Cc: Dan Streetman <ddstreet@ieee.org>
Cc: Dhananjay Phadke <dphadke@linux.microsoft.com>
Cc: Evgeniy Polyakov <johnpol@2ka.mipt.ru>
Cc: Gary R Hook <gary.hook@amd.com>
Cc: Haren Myneni <haren@us.ibm.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Joel Stanley <joel@jms.id.au>
Cc: Johnny Huang <johnny_huang@aspeedtech.com>
Cc: Kim Phillips <kim.phillips@freescale.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-aspeed@lists.ozlabs.org
Cc: linux-crypto@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Neal Liu <neal_liu@aspeedtech.com>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Pankaj Gupta <pankaj.gupta@nxp.com>
Cc: Paul Louvel <paul.louvel@bootlin.com>
Cc: Robert Jennings <rcj@linux.vnet.ibm.com>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Sahil Malhotra <sahil.malhotra@nxp.com>
Cc: Seth Jennings <sjenning@linux.vnet.ibm.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Tan Siewert <tan.siewert@9elements.com>
Cc: Thara Gopinath <thara.gopinath@linaro.org>
Cc: Thomas Huth <thuth@redhat.com>
Cc: Tom Lendacky <thomas.lendacky@amd.com>
Cc: Tudor Ambarus <tudor-dan.ambarus@nxp.com>

Lee Jones (12):
  crypto: caam - Check sg_nents_for_len() errors in rsa_edesc_alloc()
  crypto: aspeed - Use software fallback when cryptlen exceeds DMA
    buffer size
  crypto: qce - Do not free unallocated dst_tbl on CCM decrypt error
    path
  crypto: nx - Account for hdrsize when sizing compress() bounce output
  crypto: nx - Avoid 32-bit unsigned overflow in decompress() input
    check
  crypto: ccp - Validate firmware-returned blob lengths before
    copy_to_user()
  crypto: talitos - Include eptr upper bits in
    unmap_single_talitos_ptr()
  crypto: talitos - Check dma_mapping_error() in talitos_edesc_alloc()
  crypto: talitos - Check dma_mapping_error() in AEAD setkey handlers
  crypto: talitos - Check dma_map_sg() return values in ipsec_esp()
  crypto: talitos - Check dma_map_sg() return values in
    common_nonsnoop()
  crypto: talitos - Sync SEC1 bounce buffer for CPU before reading

 drivers/crypto/aspeed/aspeed-hace-crypto.c |   3 +-
 drivers/crypto/caam/caampkc.c              |   5 +
 drivers/crypto/ccp/sev-dev.c               |  30 +++++-
 drivers/crypto/nx/nx-842.c                 |   5 +-
 drivers/crypto/qce/aead.c                  |   2 +-
 drivers/crypto/talitos.c                   | 101 ++++++++++++++++++---
 6 files changed, 124 insertions(+), 22 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

